# 核心红线（always-load 摘要 · 单一事实源）

> 本文件是进入任何会话必读的红线摘要；**完整条款以各规则文件为准**，本文件不复制细则。
> 由 `CLAUDE.md` / `AGENTS.md` 经 `@` 引用自动加载；新增红线须同步此处一行（踩坑反哺见 `pitfalls.md`）。

| # | 红线 | 细则 |
|---|------|------|
| 1 | 🚫 禁止自动 git：commit / push / pull 必须用户发起，提交前先列变更清单 | `git.md` |
| 2 | 🚫 禁止自主部署：门禁4 用户签字后才可执行；备份→部署→验证→回滚按文档 | `workflow.md` · `deployment.md` |
| 3 | 🚫 未测试不允许通过：feat/fix 必须带测试（commit-msg 硬拦，禁止 `--no-verify` 绕过） | `testing.md` |
| 4 | 🚫 未测试禁止部署：`{{TEST_CMD}}` 全过 + 构建成功才可提请部署 | `deployment.md` |
| 5 | 🚫 敏感信息不入库、不落日志：只留占位符，真实值在文档仓 `credentials.local.md` | `security-check.md` |
| 6 | 🚫 不越界：AI 各角色各管一段，跨界登记退回，禁止「顺手修」 | `ai-roles.md` |
| 7 | 🚫 门禁与人工确认点 C1–C6 不得代答、默认通过或跳过；AI 不得自判豁免 | `workflow.md` |
| 8 | 🚫 重规格未 `locked` 不进实现（轻规格按分档只写 §1+§5，用户确认即定稿） | `spec-gate.md` |
| 9 | 改完回核：编码完成必须回到 spec/plan 逐条核对验收标准，禁止声称完成后发现有遗漏 | `workflow.md` |
| 10 | 代码与文档同一次变更同步提交（双仓互引文档路径） | `git.md` · `docs-flow.md` |
| 11 | 提交格式 `<type>(<scope>): <subject>`；PR 由用户创建/合并，保护分支禁止直推 | `git.md` · `pr-delivery.md` |
| 12 | 破坏性操作硬中断：force push / reset --hard / 删分支 / 服务器写 / 部署 → 停下问人（自动挡不豁免） | `workflow.md` · `server-approval.md` |
