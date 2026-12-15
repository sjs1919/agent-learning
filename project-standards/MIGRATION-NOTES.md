# MIGRATION-NOTES — 迁移说明与来源映射

> 记录模板包从 workspace / token-docs / token-hub 三级规则体系提炼时的定稿决策、每个文件的来源与脱敏动作。源规格：源仓 `agent-learning` 的 `02-specs/project-standards-template-spec-20260718.md`（v9，本归档目录不含该文件）；本包归档快照见 `APPLY-NOTE.md`。

## 一、冲突定稿四项（以规格 §2 为准）

| # | 冲突 | 定稿 | 依据 |
|---|------|------|------|
| A1 | 分支命名两套规范并存（spec 联动式 vs 语义式） | spec 联动式 `feature/YYYYMMDD_spec_<规格标识>` 为主；无 spec 杂项用 `chore\|fix/<简述>` 兜底 | spec 联动保证 git log 可追溯需求来源，与「代码与文档同包提交」原则闭环 |
| B1 | 并行 Agent 数两处矛盾（≤2 vs ≤3） | 占位符 `{{MAX_PARALLEL_AGENTS}}`，默认 2 | 机器承载力因人而异，参数化消灭矛盾源 |
| B2 | 流程图「5角色」vs 表格 9 角色 | 统一 9 角色，流程图同步改写 | 表格为准（含法律合规等后补角色） |
| B6 | WSL 测试命令两版不一致（命令与归因都不同） | 合并版：`MSYS_NO_PATHCONV=1 wsl -e bash -c '… CGO_ENABLED=1 …'`，归因写全（CGO + 文件锁双原因） | 两个失败原因独立存在，缺一个归因都会误导排查 |

## 二、来源映射表（43 文件）

### 包根（2）

| 源 | 模板文件 | 动作 |
|----|---------|------|
| 新写 | → `README.md` | 包定位 / 启用清单 / 占位符总表 / 版本锚与变更记录 |
| 新写 | → `MIGRATION-NOTES.md` | 本文件 |

### docs-repo-template（19）

| 源 | 模板文件 | 动作 |
|----|---------|------|
| token-docs `README.md` | → `README.md` | 保留目录说明/命名规范/流转规则；删除分支合并记录、汇总表、工具节；项目名 → `{{PROJECT_NAME}}` |
| 新写 | → `.gitignore` | 凭据/本地文件/临时文件三类忽略 |
| 新写 | → `credentials.local.md.example` | 警示头 + 占位符映射表 |
| token-docs `00-taskregister/_TEMPLATE.md` | → `00-taskregister/_TEMPLATE.md` | 原样复制，状态行补 ❌（对齐五状态） |
| 新写 | → `00-taskregister/taskregister-index.md` | 活跃总表 + 归档两节骨架 |
| 新写 | → `01-requirements/.gitkeep` | 空目录占位 |
| 新写 | → `06-database/.gitkeep` | 空目录占位 |
| 新写 | → `07-process/.gitkeep` | 空目录占位 |
| 新写 | → `09-reports/.gitkeep` | 空目录占位 |
| 新写 | → `11-manuals/.gitkeep` | 空目录占位 |
| 新写 | → `12-resources/.gitkeep` | 空目录占位 |
| 新写 | → `02-specs/_TEMPLATE-spec.md` | §5 验收标准（验证方式列）+ §6 人工测试清单 + EARS 示例 + 范围外 |
| 新写（结构对齐 stack-go/api.md + stack-go/error.md） | → `03-design/api-spec.md` | 版本号头 + 统一响应/分页/错误格式 + 错误码规则与分段表 + 空码表 + 接口骨架（唯一事实源） |
| 新写 | → `04-plans/_TEMPLATE-plan.md` | Phase/T 编号 + 自动验收命令字段 + E2E 节默认引用冒烟脚本 |
| 新写 | → `05-tasklist/todo.md` | 单一结构总索引 |
| 新写 | → `05-tasklist/_TEMPLATE-todo.md` | 纯状态索引（T 编号+状态+plan 锚点，禁止复制验收细节） |
| 新写 | → `08-test/_TEMPLATE-smoke-test.sh` | 健康检查 + 核心链路占位 + 非零退出码 |
| 新写 | → `10-deployment/_TEMPLATE-deploy-checklist.md` | 三段交接：编码自检 → 人工终测（最终人工测试）→ 部署审批（门禁4） |

### code-repo-template（23）

| 源 | 模板文件 | 动作 |
|----|---------|------|
| token-hub `CLAUDE.md` 核心规则精选 | → `CLAUDE.md.template` | 压缩为四块薄入口（定位/Top 红线/命令速查/指针），全量规则条款移入 rules/ |
| 新写 | → `AGENTS.md.template` | 薄引用，`@rules/rules-index.md` 语法 |
| 新写 | → `.gitignore` | `.env*`/`*.local.*`/日志/二进制/coverage 出厂卫生 |
| 新写 | → `.claude/settings.json.template` | allow/deny/hooks（映射见下节） |
| 新写 | → `.claude/hooks/guard-hard-interrupt.sh` | 3 类机器识别硬中断拦截，POSIX sh |
| workspace `.githooks/` 先例 | → `.githooks/commit-msg` | 新写脚本，校验 `<type>(<scope>): <subject>` |
| token-hub `CLAUDE.md` 按需加载表 | → `rules/rules-index.md` | 重组为触发表 + 新栈三步协议 + common 不变承诺 + 优先级声明 |
| workspace `CLAUDE.md` 任务工作流节 | → `rules/common/workflow.md` | 9 角色统一（B2）、并行 → `{{MAX_PARALLEL_AGENTS}}`（B1）、命令 → 占位符、新增执行模式两挡协议 |
| workspace 对话规范 + token-hub 补充条款 | → `rules/common/conversation.md` | 六条款合并（一次一问/停问/带方案/禁替选/一次失败即问/Bug 逐个验收） |
| token-hub 分支+提交规范 + workspace 代码更新规则 | → `rules/common/git.md` | A1 定稿命名、`master` → `{{MAIN_BRANCH}}`、type 列表与 commit-msg hook 对齐、fetch 五步协议 |
| token-docs README 流转规则 + token-hub 归档/落盘/待办条款 | → `rules/common/docs-flow.md` | 双仓分层 + `_archived-` 归档 + 待办必问登记 |
| token-hub `.trae/rules/rules_api_integration.md` | → `rules/common/api-contract.md` | 保留契约流程/微调 vs breaking/8 项核对清单/版本号规则；删除 httptest、PR 模板、页面清单等实现细节（语言无关化） |
| workspace/token-hub 服务器变更审批节 | → `rules/common/server-approval.md` | 服务器别名/IP → `{{SERVER_ALIAS_n}}`/`{{SERVER_IP_n}}`；本地直连边界改为按项目红线约定 |
| `.trae/rules/rules_arch.md` | → `rules/stack-go/arch.md` | 原样迁移 |
| `.trae/rules/rules_error.md` | → `rules/stack-go/error.md` | 补「严禁打日志然后丢弃」红线；码表链接改文档仓路径；补「存量修复一处一改」 |
| `.trae/rules/rules_logging.md` | → `rules/stack-go/logging.md` | 凭证 Header 红线泛化（去厂商专名，改「各厂商 api-key 变体」）；去日期戳 |
| `.trae/rules/rules_database.md` | → `rules/stack-go/database.md` | 原样迁移 + 补「每个 migration 必须有回滚方案」；DSN 描述去项目专属函数名 |
| `.trae/rules/rules_redis.md` | → `rules/stack-go/redis.md` | DB0~DB6 业务分配表 → 「按业务域分逻辑 DB」方法论 + 两行示例；去历史 key 白名单 |
| `.trae/rules/rules_api.md` | → `rules/stack-go/api.md` | 原样迁移 |
| `.trae/rules/rules_testing.md` | → `rules/stack-go/testing.md` | B6 合并版命令、路径 → `{{PROJECT_PATH}}`、归因写全（CGO+文件锁）；去 WSL 发行版/版本专属描述 |
| `.trae/rules/rules_ops.md` | → `rules/stack-go/ops.md` | 原样迁移（上游 API → 上游依赖） |
| token-hub `CLAUDE.md` 全局硬约束 + 服务重启三步 + 避免重复下载 | → `rules/stack-go/build.md` | Go 版本 → `{{GO_VERSION}}`、二进制名 → `{{PROJECT_NAME}}.exe`、健康检查 → `{{HEALTH_URL}}` |
| 9 角色表前端两行 + token-hub 业务约束 | → `rules/stack-vue3/frontend-core.md` | 反向生成条款；项目特有红线不进模板（见下节示例） |

## 三、settings.json / hook 与文档规则映射

| 执行层配置 | 对应文档规则 | 分层说明 |
|-----------|-------------|---------|
| allow：`{{TEST_CMD}}` / `{{BUILD_CMD}}` / `{{LINT_CMD}}` | `common/server-approval.md` 只读直接执行原则 + `workflow.md` 自动挡运行规则 | 自动挡不弹确认窗的前提 |
| allow：只读 git（status/diff/log/fetch/branch） | `common/git.md` fetch 协议 | 查询类放行 |
| deny：`docker push/rm/restart`、`scp`、`rsync` | `workflow.md` 硬中断红线 ②部署动作 | 静态兜底 |
| deny：`git push --force/-f`、`git reset --hard`、`git branch -D` | `workflow.md` 硬中断红线 ③破坏性 git | 静态兜底 |
| deny：`rm -rf` | 通用防误删 | 静态兜底 |
| hook 拦截：ssh 写模式 | `common/server-approval.md` 写入审批（ssh 不进静态 deny——只读 ssh 需放行，写入 ssh 动态判别） | 动态拦截 + 审批话术 |
| hook 拦截：部署/破坏性 git 模式 | `workflow.md` 硬中断红线 ②③ | 与 deny 双层防护（hook 带话术，deny 兜底） |
| `.githooks/commit-msg` | `common/git.md` 提交信息格式 | git 层事中校验（约束人与 AI 的所有提交）；settings 管 AI 命令执行权限（事前），互补不互替 |

第 4 类硬中断「spec 内部矛盾 / 验收标准不可自动判定」属认知判断，由 `workflow.md` 条款约束 AI 自停，执行层不覆盖。

## 四、项目自定义示例（这类内容不进模板正文）

**① 项目自定义红线**（加在项目 `CLAUDE.md` 的 Top 红线块，优先级最高）：

> 例：某行情类项目的「红涨绿跌（`--color-up: #f56c6c`）」「价格必须用 `formatPrice()`」——这是业务域约束，不是 Vue3 通用规范，因此不写入 `stack-vue3/frontend-core.md`（该文件只保留「金额展示用统一格式化函数」的通用条款），具体色值与函数名由项目 CLAUDE.md 附加。

**② 项目自定义角色体系**：

> 例：token-hub 的 `/1~/8` 行业专家角色（产品/项管/架构/开发/测试/运维/DBA/运营，绑定行业标杆项目对比）——属项目自定义评审工具，不进 `common/workflow.md` 的 9 角色门禁体系；需要时在项目 CLAUDE.md 中自行定义并与 9 角色并存（9 角色管门禁，专家角色管日常讨论）。

## 五、旧版 Trae 兜底写法（模板不出厂，需要时手工添加）

新版 Trae 全家桶已原生支持 AGENTS.md（CLI 始终自动加载；Work 桌面版开导入开关），模板因此不出厂 `.trae/`。仅当使用**旧版 Trae IDE**（只认 `.trae/rules/`）时，手工添加 `.trae/rules/ref.md`：

```markdown
---
alwaysApply: true
---

规则单一事实源：`../../rules/`，总索引 `../../rules/rules-index.md`。本文件仅为旧版 Trae 兼容指针，不承载规则条款。
```

**⚠️ frontmatter 必须写 `alwaysApply: true`**——Trae 规则文件无 frontmatter 时按「手动调用模式」处理，裸 Markdown 不会自动加载（哑弹）。

## 六、第二批来源映射（v1.5 · 20261215 三仓深挖）

> 261215 对 token-docs / token-hub / web3-wallet 三仓再挖掘（三代理逐文件），v1.4 之后各项目新长出的实践回填。锚点文档：web3-wallet `docs/04-plans/2026-11-15-六维度审查规范增强-plan.md`（修正 1–12）、token-docs `00-taskregister/20261115-review-gates-standards-sync.md`（R1~R14，两仓互证）。

| 来源 | 模板文件 | 动作 |
|----|---------|------|
| token-docs `07-process/CLI-Agent工作流-落地方案-20261114.md`（v1.2） | → `rules/common/model-dispatch.md`（新） | 五段分工模型分档、cheap/careful 手动摩擦闸门、复审协议三要素+判据表+prompt 要素、指令红线（禁"先不用写测试"）、成本三翻倍因素；去项目专属路径与模型 ID |
| workspace CLAUDE.md 子代理分派规则 + web3-wallet workflow 模型档位 | → 并入 `model-dispatch.md` | 分派映射随套餐切换、机械任务下沉、复审换档判据 |
| 新写（2026-12-15 苏总拍板的 AI 六角色分工体系：产品管规格/开发管代码+修bug/CR只走读/测试只测试/部署只部署/**AI-巡查管全角色行为巡查-矫正-记录**，跨界登记退回禁止顺手修；含自动流转与必停清单） | → `rules/common/ai-roles.md`（新） | 角色职责矩阵+输入契约+通用越界条款+角色切换机制+与门禁体系对照；与 9 角色评估表分层并存（9 角色管门禁评审，AI 角色管执行分工） |
| workspace CLAUDE.md 上下文 80% + token-hub AI_CONTEXT.md + web3-wallet handoff | → `rules/common/session-management.md`（新） | 80% 存档-恢复、handoff.md 四行追加写契约、会话级授权清单（token-docs 00-taskregister/20260625 实践） |
| token-docs `14-project-standards/spec-standard.md` | → `rules/common/spec-gate.md`（新） | 定稿门禁 10 类假设核对表+回写规则+检查清单、status: locked 契约、迁移编号全局登记防撞号、活规范命名规则 |
| token-docs `14-project-standards/git-pr-standard.md` | → `rules/common/pr-delivery.md`（新） | 保护分支红线、PR 用户创建三件套、例外登记含授权原话、已合并分支冻结（a72e7a0 事故溯源） |
| token-docs spec-standard §六 | → 并入 `pr-delivery.md` | 多规格分支追逐（stacked）+逐一 PR+合并后验收 |
| token-docs `14-project-standards/acceptance-standard.md` | → 并入 `rules/common/testing.md` | 上线前真实测试报告硬门禁、L1~L4、数据断言三段证据、豁免书面登记格式 |
| web3-wallet `rules/common/testing.md` §反向边界用例 | → 并入 `rules/common/testing.md` | 三类反向用例（异常输入/并发/重复调用）+ C3 |
| token-hub `DEVELOPMENT.md` AG-13 + `scripts/test-gate.sh`/`mig-check.sh` | → 并入 `rules/common/testing.md` §防假绿 + `rules/stack-go/testing.md` | DSN 必填禁 skip 假绿、-shuffle=on、基线快照校验、嵌入式替身 grep 门禁 |
| web3-wallet `rules/common/secrets-check.md` | → `rules/common/security-check.md`（新） | 8 条 grep 电池、豁免机制（AI 不得自行判定）、安全四查（SQL 注入/越权/输入校验+C4）、云凭据前缀去厂商特化保留通用示例 |
| web3-wallet `rules/common/workflow.md`（11-15 批） | → 并入 `rules/common/workflow.md` | 前置三检 G1/G2/G3、自述清单《执行流程与异常路径清单》、人工确认点 C1–C6 集中表（AI 不得代答） |
| web3-wallet `rules/common/deployment.md` §灰度 | → 并入 `rules/common/deployment.md` | 回滚开关 feature flag 优先于镜像回滚、1%→10%→100% 阶梯、C5、判据 |
| web3-wallet `rules/common/api-contract.md` §常量分端 | → 并入 `rules/common/api-contract.md` | 模糊地带业务常量后端定义前端调用、禁平行复制 |
| web3-wallet `rules/stack-java/arch.md` §常量与魔法值 | → 并入 `rules/stack-java/arch.md` | DDD 按域常量化、跨域禁倒挂、会变值进配置、Checkstyle MagicNumber 联动 |
| web3-wallet `backend/checkstyle.xml` + 父 pom 接线 + `rules/stack-java/build.md` §静态扫描 | → 并入 `rules/stack-java/build.md` | 最小规则集清单、validate 绑定、`${session.executionRootDirectory}` 写法、新增即 FAIL/存量先清零/测试源码不扫三原则 |
| web3-wallet `rules/stack-java/observability.md`（第 10 文件） | → `rules/stack-java/observability.md`（新） | 9 类执行点探针清单、三能力、Probe 实现约定、审计独立 logger、指标与告警（先有探针再有指标）；包名占位符化 |
| web3-wallet `.githooks/commit-msg`（2026-11-14 未测试门禁） | → 重写 `code-repo-template/.githooks/commit-msg` | 新增第 2 段未测试门禁（feat/fix 源码 diff 非空+测试 diff 空→拦，白名单即 commit type）；匹配模式改通用多栈并注明按项目改配 |
| web3-wallet `.gitignore` 敏感块 + `.claude` 三行式 | → `code-repo-template/.gitignore` | 敏感配置块前置；`.claude/* + !settings.json + !hooks/` |
| token-hub `.claude/settings.json`(MCP 白名单) + `settings.local.json`(227 条积累, 含明文凭证反例) + `docs/p.txt` 反面案例 | → README 启用清单第 10 条 | 双层模式（入库层白名单/local 层按用积累）+「清理历史明文凭据」启用检查项 |
| token-hub `.superpowers/sdd/` 产物目录约定 | → 备忘（不单独立文件）：SDD 产物 task-N-brief/report/review-diff/progress 落盘模式随技能使用 | 后续需要时并入 skill-integration.md |
| token-docs `00-taskregister/20260619-spec-unfulfilled-registry.md` | → 并入 `rules/common/docs-flow.md` | 规格未履行登记（规格→P0-P3 反向盘点） |
| token-docs `00-taskregister/20260624-codereview-p0-rules.md` | → 并入 `rules/common/docs-flow.md` | 规范债务登记（审视→P0→追踪→验收闭合） |
| token-hub README docs 索引过时/双分支命名两版教训 | → 并入 `rules/common/docs-flow.md` | 文档一致性自检条款 |
| web3-wallet `rules/common/pitfalls.md` 回填通道 | → 并入 `rules/common/pitfalls.md` | 通用反哺回填模板包并记 README 变更记录 |
| token-hub 专家角色 `/1~/8`、项目主题色等行业域约束 | **不收**（MIGRATION-NOTES §四既定原则：项目自定义不进模板正文） | 维持现状 |

### 明确核对过「已覆盖、未重复收」的

三仓与模板同源的部分（四门禁/两挡/对话六条款/TDD 三层/部署金线/API 契约/服务器审批/双仓 13 目录/分支命名 spec 联动式/WSL 命令合并版 B6/Go/Vue3 栈规则/凭据 credentials.local.md 机制/AGENTS 薄引用/ deny+hook 双层布防）——MIGRATION-NOTES 第一批已映射，本轮不再重复收录。

### 遗留裁决点（收进来的内容中标注）

- stack-java 占位模块 README 与父 pom modules 列表不一致、mybatis-plus 版本未上收 dependencyManagement——web3-wallet 项目内待修，不影响模板
- `.understand-anything/` 可提交（skill-integration 建议）vs `.gitignore` 忽略（web3-wallet 现状）——两仓矛盾，模板暂不表态，启用时项目自决
