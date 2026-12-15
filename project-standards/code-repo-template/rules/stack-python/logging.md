# 日志与观测规则（Python）

- 用标准 `logging`（或结构化日志库），禁止业务代码散落 `print`（调试输出解决后立即删除）
- 每条日志带 `trace_id`（中间件生成 / 透传，经 contextvars 绑定），可按值串联整条链路
- 敏感信息禁止入日志（password / token / secret / 身份证 / 手机号等，见 `common/security-check.md`）
- 审计日志用独立 logger / 独立输出（append-only，按合规周期归档），不得因异常丢失
- 关闭第三方库的重复传播，避免一条日志多处打印
