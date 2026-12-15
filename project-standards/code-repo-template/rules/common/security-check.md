# 敏感信息与安全检查

> 来源：门禁3 走读实践（8 条 grep 电池 + 豁免机制 + 安全四查，2026-11-15 起）· v1.5 收录
> 适用环节：门禁3 CR 走读（走读前 G1 静态扫描 + 走读时逐条判定）
> 目标：**敏感信息不硬编码、不落日志**——代码、配置、日志、异常消息里都不能出现真实凭证。

## 一、什么算敏感信息

| 类别 | 示例 |
|------|------|
| 私钥 / 助记词 | 64 位 hex 私钥、12/24 词助记词、keystore 密码 |
| API 密钥 / Token | 云厂商 AK/SK（AKIA…）、`sk-…`、`AIza…`、JWT |
| 账号凭证 | DB 密码、Redis 密码、注册中心凭证、SMTP 密码 |
| RPC / 服务凭据 | 含 key 的 URL（`…/v3/<key>`）、带 user:pass 的 URL |
| 个人敏感数据 | 真实身份证号、银行卡号、手机号（非脱敏样例） |

## 二、两查（8 条 grep 命令电池，对 diff 执行）

> **可执行版**：`sh scripts/security-scan.sh`（扫 staged diff，G1 门禁直接用）；`sh scripts/security-scan.sh --all` 全仓基线扫描；退出码非 0 = 命中。下列 8 条为等价手写版备查。

```bash
# ① 私钥 / 64 位 hex（含 0x 前缀）
git diff --staged | grep -nE '\b(0x)?[0-9a-fA-F]{64}\b'
# ② 助记词（连续 12+ 个英文单词）
git diff --staged | grep -nE '\b([a-z]{3,8}[[:space:]]+){11,}[a-z]{3,8}\b'
# ③ 密钥/密码/令牌赋值字面量
git diff --staged | grep -niE '(password|passwd|secret|token|api[_-]?key|privatekey|mnemonic)[[:space:]]*[:=][[:space:]]*["'\''][^"'\'']{4,}["'\'']'
# ④ 常见云厂商凭据前缀
git diff --staged | grep -nE '(AKIA[0-9A-Z]{16}|sk-[A-Za-z0-9]{20,}|AIza[0-9A-Za-z_-]{35})'
# ⑤ 含凭据的 URL
git diff --staged | grep -nE '(v3/[0-9a-fA-F]{8,}|https?://[^/@[:space:]]+:[^/@[:space:]]+@)'
# ⑥ 日志语句携带敏感变量
git diff --staged | grep -nE '(log|logger|LOG)\.(trace|debug|info|warn|error)\(.*(privateKey|mnemonic|password|secret|credential|signed|signature|rawTransaction)'
# ⑦ 构造器/探针字段携带敏感键
git diff --staged | grep -nE '\.with\(["'\''](privateKey|mnemonic|password|secret|credential)'
# ⑧ 控制台/异常泄漏签名材料
git diff --staged | grep -nE '(System\.out|printStackTrace|console\.log).*(hex|signed|raw)'
```

> 未暂存时把 `--staged` 换成 HEAD 对比（`git diff HEAD`）；全仓基线扫描（首次/月度）把前缀换成 `grep -rn` 扫源码目录。

## 三、豁免（缺一不可）

仅限**公开开发密钥**（如本地链预置账户私钥：公开常量、仅本地、无真实资金）：

- 同时满足：① 仅出现在测试或本地干跑代码 ② 紧邻注释写明「公开开发密钥，无真实资金」③ 不被任何生产路径引用
- 豁免须在走读报告登记：`文件:行 豁免理由`
- **助记词、API key、云凭据、真实私钥一律无豁免**
- **脱敏测试假值**：测试脱敏逻辑用的明显假值、且断言其被渲染为 `***` → 不视为硬编码

## 四、走读判定与报告

1. 跑 §二 全部命令，命中即进入判定
2. 逐条判定：豁免（§三）→ 记录；其余 → **FAIL 必须修复**（改环境变量 / `credentials.local.md`（gitignored）/ 占位符）
3. 日志侧：日志语句 / 探针字段 / 异常消息出现凭证、签名材料、原始交易 hex → **FAIL**
4. 报告格式：`敏感信息检查：硬编码 X 处（豁免 Y，修复 Z）| 日志泄漏 0 处 → ✅`

## 五、红线

- 修复只能「移出代码」，**禁止**「注释掉」「改变量名不改值」等规避手法
- 历史已提交的明文凭证：立即登记 P0，**凭证轮换优先于历史清洗**
- **AI 不得自行判定豁免**——豁免项必须逐条列给用户确认（人工确认点 C2）

## 六、安全四查（走读执行，四查全 PASS 走读才通过；确认点 C4）

### 6.1 SQL 注入

```bash
# ORM 映射文件中模板变量直接拼接（应一律参数化占位符）
grep -rn '\${' <mapper 目录> --include=*.xml
# 字符串拼接 SQL
git diff --staged | grep -niE '"(SELECT|INSERT|UPDATE|DELETE)[^"]*"[[:space:]]*\+'
```
- 判定：SQL 出现模板变量拼接 = FAIL（动态表名等白名单场景须注释 + 用户确认）；字符串拼接 = FAIL

### 6.2 越权（鉴权缺失）

- 新增端点必须有鉴权（注解/网关/登录态校验），或注明「公开接口」并给理由
- 检查：列出 diff 新增端点 → 逐个对照鉴权

### 6.3 输入校验

- 入参必须有校验注解或显式手动校验；**金额、地址类参数必须有格式与范围校验**
- 判定：新增端点入参无任何校验 = FAIL

### 6.4 报告格式

`安全四查：SQL 注入 0 | 鉴权缺 0 | 校验缺 0 | 密钥/日志 0 泄漏 → ✅`（任何一项非 0 → 修复后重查）
