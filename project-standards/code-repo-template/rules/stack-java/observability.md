# 可观测与探针规范（Java/Spring · 执行点强制）

> 目标：**每一步操作都有执行点探针**——可探测（发生了什么、耗时多少）、可评估（指标可聚合、可对比）、可审计（谁 / 什么 / 多少钱 / 哪笔交易，可追溯）。
> 与 `logging.md` 的关系：`logging.md` 管基础日志框架与 traceId 透传；本文件管**执行点探针 + 审计日志**的强制要求。
> 来源：web3-wallet 探针实践（Probe 工具族 + 9 类执行点清单）· v1.5 收录 · 实现由代码强制，不靠自觉。

## 一、探针点强制清单（缺一即走读不过）

| 步骤类型 | 必须打探针 | 必带字段 |
|---------|-----------|---------|
| 外部调用（RPC / HTTP / DB / Redis / MQ） | ✅ 每次调用一个 | 端点标识、重试次数、耗时、状态 |
| 本地签名 / 加密操作 | ✅ | 关键标识、耗时（**禁止**记录私钥 / 签名材料） |
| 关键写操作广播 / 提交 | ✅ + **审计** | 标识符、限额参数、提交结果 |
| 回执 / 结果轮询 | ✅ 整段一个 | 业务标识、轮询次数、总耗时、最终状态 |
| 最终性 / 异步确认等待 | ✅ | 目标状态、已确认状态、等待秒数 |
| 状态迁移（申请/冻结/确认/失败） | ✅ + **审计** | 迁移前后状态、触发者、依据 |
| 金额计算 / 账务变动 | ✅ + **审计** | 币种、最小单位金额（**字符串**） |
| 定时任务 / 扫描循环 | ✅ 每轮一个 | 扫描区间、处理条数、跳过/失败数 |
| 异常与重试 | ✅ | 错误类型、重试序号、是否可重试 |

> 判定口径：**一个「会失败、会耗时、会影响资金或状态」的执行点 = 一个探针**。纯内存计算、getter、格式化为非执行点，不强制。

## 二、三个能力（验收口径）

### 2.1 可探测
- 每个执行点输出**一行结构化日志**：`kind` + `stage` + `op` + `probeId` + `status` + `durMs` + `traceId`（MDC 存在时）+ 业务字段
- 同一请求内全部探针共享 `traceId`，可按值检索串联整条链路

### 2.2 可评估
- 字段可聚合：按 `stage` 统计 P50/P99 耗时、成功率、重试次数
- 慢执行点自动升级日志级别（默认 >1000ms → WARN），失败 → ERROR
- 指标清单随规格确定：扫描延迟、外部调用错误率、Pending 时长、对账差异等

### 2.3 可审计
- **独立 logger `audit`** + 独立 appender（append-only；按合规周期归档，不随手删除）
- 关键字段：`operation` / actor / amount（最小单位字符串）/ 业务标识 / before→after 状态 / probeId
- **禁止**：私钥、助记词、完整签名材料、RPC 凭据
- 审计与业务日志**不得混写**；审计不得因异常丢失（失败路径也要写出）

## 三、实现约定（强制）

```java
// 单行执行点：Probe.call 自动计时 + 自动 FAIL 捕获且不吞异常
BigInteger nonce = Probe.call("RPC", "eth_getTransactionCount",
        () -> web3j.ethGetTransactionCount(from, PENDING).send().getTransactionCount());

// 多行执行点：try-with-resources + catch 内 fail 再抛出
try (Probe p = Probe.start("CHAIN", "pollReceipt").with("txHash", txHash)) {
    try {
        ... // 轮询
        p.with("attempts", attempts);
    } catch (Exception e) {
        p.fail(e);
        throw e;   // 探针不得吞异常
    }
}

// 审计：关键动作完成后
Probe.audit("TRANSFER", "broadcast")
        .with("from", from).with("to", to)
        .with("valueWei", value.toString())
        .close();
```

红线：
1. 统一用项目公共探针工具（`{{PROJECT_PACKAGE}}.common.probe.Probe` 同型实现），**禁止手工计时 / System.out / printStackTrace**
2. 探针**不得改变业务语义**——异常必须继续向上传播（`fail()` 只记录，不吞）
3. **敏感键自动脱敏**：key 名含 `key/secret/mnemonic/password/credential` → 值渲染为 `***`；完整检查见 `common/security-check.md`
4. 字段只放**标量**（禁止对象 `toString()` 直接入字段）；金额一律「最小单位 + 币种」两个字段
5. 各服务 `logback-spring.xml` 必须为 `probe` 与 `audit` 两个 logger 配置 appender

## 四、门禁与验证

- **门禁3 前置三检**（`common/workflow.md` §前置三检）：G1 静态 / G2 动态编译 / G3 测试检测全部 PASS 才允许开始 CR 走读
- **走读检查项**（门禁3 内逐条核）：
  1. 对照 §一 清单逐执行点检查探针——**无探针 = 不通过**
  2. 字段合规：是否泄漏私钥/签名材料/凭据——**泄漏 = 不通过**
  3. 失败路径：`fail()` 是否在 catch 内调用、原异常是否继续抛出——**吞异常 = 不通过**
  4. 审计点：关键写操作/状态迁移/账务变动是否有 audit 记录
- **测试要求**（未测试不允许通过）：
  - 探针工具本身必须带单测（渲染格式 / 脱敏 / 失败路径 / close 幂等）
  - 业务探针点由集成测试覆盖（干跑/集成测试应看到每个执行点至少一行 probe 日志）

## 五、指标与告警（服务化阶段启用 · 条款先立）

- **指标**：核心接口三指标——QPS、错误率、RT（Micrometer 自动埋点 + `/actuator/prometheus` 暴露；自定义业务指标用 Counter / Timer）
- **新增接口必须同步提交指标定义**（走读检查项）：QPS / 错误率 / RT 至少其二 + 业务语义指标
- **告警**：错误率、P99 RT、probe FAIL 数、对账差异四类设阈值告警（第一阶段日志告警，Alertmanager 后置）
- 探针日志是排查层，指标是聚合层——**先有探针再有指标**，禁止只上指标不留探针
