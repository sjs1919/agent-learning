# 规则总索引

> **规则优先级（冲突裁决顺序）**：项目 CLAUDE.md 附加红线 > `stack-*/` > `common/`。
> **先看核心红线摘要**：`common/core-redlines.md`（always-load；只读本表前先过一遍）。

## 触发场景 → 加载文件

| 触发场景 | 加载文件 |
|---------|---------|
| TDD / 单测 / 集成测试 / E2E（流程与分层） | → `common/testing.md` |
| Go 测试执行 / WSL / Mock / 字段对齐 | → `stack-go/testing.md` |
| 前端测试执行 / Vitest / Playwright | → `stack-vue3/frontend-core.md` |
| 任务拆分 / 四门禁 / 执行模式（自动挡） | → `common/workflow.md` |
| 提问 / 需求澄清 / Bug 修复节奏 | → `common/conversation.md` |
| 需求澄清 / UI 原型设计（Superpowers Brainstorming） | → `common/skill-integration.md` |
| 需求变更影响分析 / 知识图谱（CodeGraph + Understand-Anything） | → `common/skill-integration.md` |
| 分支 / 提交 / 代码更新 | → `common/git.md` |
| 文档流转 / 归档 / 待办登记 | → `common/docs-flow.md` |
| 踩坑 / 教训沉淀 / 规范反哺 | → `common/pitfalls.md` |
| 前后端接口对接 / API 文档同步 | → `common/api-contract.md` |
| 部署 / 发布 / 镜像构建 / 回滚 | → `common/deployment.md` |
| 服务器操作（读/写边界） | → `common/server-approval.md` |
| handler / service / repository 分层 | → `stack-go/arch.md` |
| 错误处理 / 错误码 | → `stack-go/error.md` |
| 日志 / SSE 流 | → `stack-go/logging.md` |
| 数据库 / 迁移脚本 | → `stack-go/database.md` |
| Redis / 缓存 | → `stack-go/redis.md` |
| API 设计（URL/分页/响应） | → `stack-go/api.md` |
| 测试 | → `stack-go/testing.md` |
| 运维 / 优雅关闭 | → `stack-go/ops.md` |
| 构建 / 服务重启 / 版本约束 | → `stack-go/build.md` |
| Controller / Service / Repository 分层、微服务边界 | → `stack-java/arch.md` |
| 异常处理 / 错误码 | → `stack-java/error.md` |
| 日志 / traceId 透传 | → `stack-java/logging.md` |
| MySQL / MyBatis-Plus / Flyway / BigDecimal / 事务 | → `stack-java/database.md` |
| Redis / 缓存 / 分布式锁 | → `stack-java/redis.md` |
| API 设计（URL/分页/统一响应） | → `stack-java/api.md` |
| 测试（JUnit / Mockito / 分层） | → `stack-java/testing.md` |
| 运维 / 健康检查 / 优雅关闭 | → `stack-java/ops.md` |
| 构建 / Maven / 版本约束 / 启动 | → `stack-java/build.md` |
| 前端组件 / 页面 / 状态管理 | → `stack-vue3/frontend-core.md` |
| AI 角色分工 / 越界禁令 / 角色交接 | → `common/ai-roles.md` |
| 多模型分档 / 复审协议 / 成本治理 | → `common/model-dispatch.md` |
| 会话交接 / 上下文存档 / 会话级授权清单 | → `common/session-management.md` |
| 规格定稿 / 假设核对 / 迁移编号登记 | → `common/spec-gate.md` |
| PR 创建 / 分支追逐 / 保护分支红线 | → `common/pr-delivery.md` |
| 敏感信息扫描 / 安全四查 | → `common/security-check.md` |
| 新增依赖 / 升级依赖 / 许可证与 CVE | → `common/dependency.md` |
| 校园/未成年人合规 / 隐私 / AI 口径 | → `common/compliance.md` |
| Java 可观测 / 探针 / 审计 / 指标告警 | → `stack-java/observability.md` |
| 上线验收报告 / 反向边界用例 / 防假绿 | → `common/testing.md` |
| Python 分层 / 配置与依赖注入 / 静态检查 | → `stack-python/arch.md` |
| Python 异常处理 / 错误码 | → `stack-python/error.md` |
| Python 日志 / 观测 / 审计 | → `stack-python/logging.md` |
| MySQL / 迁移 / 事务 / 数据权限（Python） | → `stack-python/database.md` |
| Python 测试执行 / pytest / mock | → `stack-python/testing.md` |
| Python 版本 / Docker 构建 | → `stack-python/ops-build.md` |

## 新栈追加协议（三步）

1. 新建 `stack-<x>/` 目录
2. 按 stack-go 九文件骨架逐条填写：arch / error / logging / db / cache / api / testing / ops / build

> **文件数按栈特性裁剪**——九文件骨架供参考；前端栈（如 Vue3）可合并为单文件 `frontend-core.md`（组件/类型/质量/硬约束/测试 五段），Python 可按需 6 文件；裁多少以覆盖该栈常见风险为准（Go 9 / Java 10 / Python 6 / Vue3 1 均为有意裁剪）
3. 在上表追加对应触发行

**`common/` 永不因换栈修改** —— 通用层与语言无关，新技术栈只做追加，不动已有文件。
