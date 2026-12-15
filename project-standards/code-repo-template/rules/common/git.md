# Git 规范

## 红线

- **禁止自动 git**：commit / push / pull 必须用户发起；提交前先列出变更清单待用户确认
- **远程分支查询必须先 fetch**：列出/搜索远程分支前必须先 `git fetch <remote>`，禁止直接用本地缓存 `git branch -r`

## 分支管理

- **生产分支**：`{{MAIN_BRANCH}}`
- **分支命名（spec 联动式为主）**：`feature/YYYYMMDD_spec_<规格标识>`，规格标识与文档仓 `02-specs/` 中的规格文档名一致（去日期、去 `-spec` 后缀、全小写）
- **无 spec 杂项兜底**：`chore/<简述>` 或 `fix/<简述>`

命名步骤：找到规格文档 → 去掉文件名末尾日期 → 去掉 `-spec` 后缀 → 全小写 → 拼装 `feature/当天日期_spec_<结果>`。

## 提交规范

### 核心原则：代码与文档同一次变更同步提交（双仓）

每一份功能代码必须和它的 spec 规格 + plan 计划在**同一次变更**中提交：代码仓提交代码，文档仓同步提交/更新 spec + plan，commit body 引用文档路径——git log 才能追溯需求来源。跨仓无法同一 commit，以「两边同批提交 + 相互引用」为准。

### 提交信息格式

```
<type>(<scope>): <subject>

关联规格：<文档仓>/02-specs/<spec>.md
关联计划：<文档仓>/04-plans/<plan>.md（如有）
```

- **type** ∈ `feat|fix|docs|refactor|test|chore|style|perf`（与 `.githooks/commit-msg` 校验一致）
- **scope**：模块标识；**subject**：中文简述；`<type>(<scope>):` 后的空格可省略，由 commit-msg 统一校验
- 纯杂项无 spec 的用 `chore`

### 提交分组

- 一个功能模块 1 个 commit（代码 + spec + plan 一起）
- 一个补丁规格 1 个 commit；独立 bug 修复 1 个 commit（测试 + 修复一起）

## 代码更新规则（强制）

**禁止凭本地状态判断「已是最新」。** 每次更新代码必须：

1. `git fetch origin` — 先拉取所有远程分支引用
2. 检查当前分支是否有远程跟踪分支
3. 如有 → `git log HEAD..origin/<当前分支> --oneline` 逐条比对
4. 同时检查 `origin/{{MAIN_BRANCH}}` 是否有新提交
5. **全部确认无新提交后，才能说「已是最新」**

反例（禁止）：`git status -sb` 显示 `[ahead 2]` 就下结论「远程无新代码」。

## 平台

Git 平台：{{GIT_PLATFORM}}。hooks 启用：`git config core.hooksPath .githooks`。

## PR 交付（详细红线见 `common/pr-delivery.md`）

- 保护分支（release / 主分支）禁止直接 merge + push；本地保护分支只允许 `git pull --ff-only`
- **PR 一律由用户创建/合并**：AI 提供 PR 三件套（创建链接 + 标题 + 描述），禁止索要令牌代建
- 已合并分支冻结：合并后禁止再 push，后续修复拉新分支
- 直接 push 保护分支的例外仅限用户当次明确授权，且必须在任务登记中记录「日期 + SHA + 原因 + **授权原话** + 影响范围」；未登记 = 流程违规

## 未测试门禁（提交硬拦）

feat/fix 提交改了源码但没改任何测试文件 → `.githooks/commit-msg` 直接拦截（docs/refactor/style/chore/test/perf 豁免；误伤出口是用准确 type 重试，不是 `--no-verify`）。规则依据见 `common/testing.md` §质量门禁；hook 实现见 `.githooks/commit-msg` 第 2 段（源码/测试文件匹配模式按项目技术栈改配）。
