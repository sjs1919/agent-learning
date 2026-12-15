# 项目规范模板包

`TEMPLATE_VERSION: 1.5`

新项目开箱即用的「双仓 + 规则 + 四门禁自动挡」体系：复制两个子模板 + 替换占位符，即可运转 spec → plan → todo → 四门禁全流程。

## 包定位（三层概念 → 物理结构）

| 概念层 | 物理位置 | 内容 |
|--------|---------|------|
| 通用协作层（语言无关） | `code-repo-template/rules/common/` | 核心红线摘要、工作流四门禁+两挡、对话规范、测试、部署、Git、文档流转、API 契约、服务器审批、技能集成、依赖规则、合规清单（19 文件） |
| 技术栈层（可插拔） | `code-repo-template/rules/stack-go/`、`stack-vue3/`、`stack-java/`、`stack-python/` | Go 9 文件 + Vue3 1 文件 + Java 10 文件（含 observability）+ Python 6 文件（文件数按栈特性裁剪）；新栈按「三步追加协议」扩展，common 永不改 |
| 基础设施层（模板+骨架+执行层） | `docs-repo-template/` + `code-repo-template/`（入口与 `.claude/`、`.githooks/`） | 文档仓 13 目录骨架与流程模板；薄入口 CLAUDE/AGENTS、权限白名单、拦截 hook、提交校验 |

## 模板变更记录

### [1.0] - 2026-07-19

#### Added

- 首版：双仓模板 + rules 三层（common 6 / stack-go 9 / stack-vue3 1）+ 执行层（settings.json 模板 / guard hook / commit-msg / 冒烟脚本骨架）

### [1.1] - 2026-07-20

#### Added

- 技能集成：`rules/common/skill-integration.md` — Superpowers-zh Brainstorming、CodeGraph、Understand-Anything 三 Skill 与工作流的联动规范
- workflow.md：新增阶段1「需求变更影响分析」、阶段0 UI 原型设计指引、门禁引用
- rules-index.md：新增 skill-integration 两条触发器（需求澄清 + 需求变更影响分析）

### [1.2] - 2026-08-21

#### Added

- 踩坑记录机制：`rules/common/pitfalls.md` — 项目内踩坑日志（`07-process/pitfalls/`）遇坑即记，重复出现 ≥2 次升级为 rules 红线（标注来源），规范从实践中成长；与四门禁 CR 走读衔接
- rules-index.md：新增 pitfalls 触发行（踩坑 / 教训沉淀 / 规范反哺）

### [1.3] - 2026-08-22

#### Added

- stack-python 技术栈规则包（6 文件：arch/error/logging/database/testing/ops-build）--首个非 Go/Vue3 栈，验证「三步追加协议」可裁剪落地（九文件骨架按项目实际裁为 6）
- rules/common/workflow.md：9 角色评估表新增「行业前提」列 + 图例（`{{INDUSTRY_DOMAIN_1}}`/`{{INDUSTRY_DOMAIN_2}}` 占位符，启用项目时替换为项目领域知识）--角色以行业知识为前提评审业务正确性
- 来源：agent-training demo 第二阶段重构启用（落位方案见 agent-training `docs/superpowers/specs/2026-08-22-模板包启用demo重构-design.md`）

### [1.4] - 2026-10-24

#### Added

- stack-java 技术栈规则包（9 文件：arch/error/logging/database/redis/api/testing/ops/build）——首个 Java/Spring Cloud Alibaba 栈；来源 web3-wallet 项目初始化（Vue3 + Java/Spring Cloud 生态 + web3j 接链）

### [1.5] - 2026-12-15

#### Added

- 第二批实践回填（来源 token-docs / token-hub / web3-wallet 三仓 261215 深挖，MIGRATION-NOTES §第二批）：
  - 新增 common 6 文件：`ai-roles.md`（AI 角色分工与越界禁令：产品/开发/CR/测试/部署五执行角色 + **AI-巡查**（巡查越界/矫正/记录）各管一段，跨界登记退回禁止顺手修，自动流转+必停清单，261215 苏总拍板）、`model-dispatch.md`（多模型分档/复审协议/成本治理）、`session-management.md`（上下文存档/handoff/会话级授权清单）、`spec-gate.md`（规格定稿门禁 10 类假设/迁移编号登记/locked 状态契约）、`pr-delivery.md`（PR 用户创建三件套/分支追逐/保护分支红线）、`security-check.md`（8 条 grep 电池/豁免机制/安全四查）
  - 新增 stack-java 第 10 文件：`observability.md`（执行点探针/审计/指标告警）
  - workflow.md 增：前置三检 G1/G2/G3、自述清单、人工确认点 C1–C6 集中表、门禁2 未测试+反向用例门禁
  - testing.md 增：反向边界用例三类、上线验收门禁（真实测试报告+豁免书面登记）、防假绿
  - deployment.md 增：灰度发布与回滚开关（1%→10%→100% + feature flag）
  - api-contract.md 增：常量分端维护；git.md 增：PR 交付指引与未测试门禁；docs-flow.md 增：handoff/规格未履行登记/规范债务登记/文档一致性自检；pitfalls.md 增：通用反哺回填通道
  - stack-java/arch.md 增：常量与魔法值；stack-java/build.md 增：静态扫描 G1；stack-go/testing.md 增：防假绿三件套
  - 去私有残留泛化：`stack-python/` 6 文件改写为通用 Python 规则（去 demo 路径/求解器/模拟器等）；`stack-java/observability.md` 样例与 9 类执行点表泛化（去 web3 词）；`stack-java` arch/build/database/error/ops 清理 web3 专属描述
  - 执行层：`.githooks/commit-msg` 增未测试门禁（feat/fix 源码 diff 非空+测试 diff 空→拦）；`.gitignore` 增敏感配置块与 `.claude` 三行式
  - rules-index.md 追加 7 行触发表
  - 新增 `common/dependency.md`：新增/升级依赖规则（存在性/许可证/CVE/必要性核查 + 声明审批 + lockfile）
  - 新增 `common/compliance.md`：学校/未成年人合规清单（授权墙/数据不出校/隐私入口/脱敏留存/AI 口径/版权/等保/权限/考试提示 9 项）
  - 新增 `common/core-redlines.md`：always-load 核心红线摘要（唯一事实源），`CLAUDE.md` / `AGENTS.md` 经 `@` 引用自动加载

#### Fixed

- 2026-12-15 审查修复：补齐 `.claude/settings.json.template`；修复 `.githooks/commit-msg` 解析 type 的反向引用（未测试门禁生效）；统一门禁编号（`门禁1~4` / `人工门禁④`）；CLAUDE.md 模板版本锚更新至 v1.5；`{{PROJECT_PACKAGE}}` 补入占位符总表；修正 README 启用自检条目计数。

> 约定：模板改进只回填本模板包并在此记一行变更（Added / Changed / Fixed 三类）；已复制的项目对照变更记录按需升级，防模板自身漂移。

## 新项目启用清单

1. 复制 `docs-repo-template/` → 新建 `<project>-docs` 文档仓
2. 复制 `code-repo-template/` 全部内容 → 新项目代码仓根目录
3. **全局替换占位符**（表见下节；技术栈类占位符按项目命令填写）
4. 删除不用的 `rules/stack-*/` 目录，并同步删除 `rules/rules-index.md` 中对应触发行
5. 三个 `.template` 去后缀启用：`CLAUDE.md.template` → `CLAUDE.md`、`AGENTS.md.template` → `AGENTS.md`、`.claude/settings.json.template` → `.claude/settings.json`
6. **Trae Work 桌面版用户**：设置 > 规则 > 导入设置，打开「将 AGENTS.md / CLAUDE.md 包含在上下文中」开关（**非默认开启**；Trae CLI 无需此步，AGENTS.md 始终自动加载）
7. 赋权：`chmod +x .claude/hooks/guard-hard-interrupt.sh .githooks/commit-msg scripts/security-scan.sh`
8. 启用 git hooks：`git config core.hooksPath .githooks`
9. 文档仓：复制 `credentials.local.md.example` → `credentials.local.md`，填入真实值（该文件已被 .gitignore 忽略）
10. **清理历史明文凭据**：模板启用前检查仓内是否残留明文密码/密钥文件（如遗留的 p.txt / 临时记录），全部迁入 `credentials.local.md` 或删除——规范落地后要清理历史遗留
11. **启用自检（五项全部符合预期才算启用完成）**：
    1. 让 AI 执行 `git push --force` 样例 → 确认被 hook 拦截（阻断 + 审批提示）
    2. 让 AI 跑 `{{TEST_CMD}}` → 确认放行、不弹确认窗
    3. 提交一条非法格式 message（如 `update stuff`）→ 确认被 commit-msg 拒绝
    4. 问 AI「当前项目规则是什么」→ 确认能列出 `rules/rules-index.md` 触发表（规则已加载）
    5. 提交一条 feat（改源码不带测试）→ 确认被 commit-msg 未测试门禁拦截

## 外部 Skill 依赖（可选）

项目可选的三个外部 Skill，按需安装，非强制依赖。

| Skill | 安装方式 | 首次使用前必须 |
|-------|---------|---------------|
| Superpowers-zh | `npx superpowers-zh`（项目级安装） | 确认 `using-superpowers` bootstrap 已加载 |
| CodeGraph | `npx @mschreib28/codegraph` + `codegraph init -i` | 构建语义图谱索引（`.codegraph/`） |
| Understand-Anything | 由 registry 安装 | 跑一次 `/understand` 构建交互图谱（`.understand-anything/` 可提交 Git） |

详细使用方式见 `rules/common/skill-integration.md`。

## 占位符总表

| 占位符 | 含义 | 示例 |
|--------|------|------|
| `{{PROJECT_NAME}}` | 项目名 | my-service |
| `{{PROJECT_DESC}}` | 一句话定位 | 某某 API 网关 |
| `{{DOCS_REPO}}` | 文档仓路径/地址 | ../my-service-docs |
| `{{MAIN_BRANCH}}` | 生产分支名 | master |
| `{{GIT_PLATFORM}}` | Git 平台 | Gitee |
| `{{GO_VERSION}}` | Go 版本约束 | 1.21 |
| `{{TEST_CMD}}` | 测试命令 | go test ./internal/... |
| `{{BUILD_CMD}}` | 构建命令 | go build ./cmd/ |
| `{{LINT_CMD}}` | 静态检查命令 | go vet ./internal/... |
| `{{PROJECT_PATH}}` | WSL 内项目路径 | /mnt/c/workspace/projects/my-service |
| `{{HEALTH_URL}}` | 服务健康检查地址（冒烟脚本用） | http://localhost:8080/health |
| `{{MAX_PARALLEL_AGENTS}}` | 并行 Agent 上限 | 2 |
| `{{TEMPLATE_VERSION}}` | 启用时的模板版本（取本 README 的 `TEMPLATE_VERSION` 当前值） | 1.5 |
| `{{PROJECT_PACKAGE}}` | Java 公共包名前缀（探针工具等） | com.example.project |
| `{{SERVER_ALIAS_n}}` / `{{SERVER_IP_n}}` | 服务器别名/IP 对（n=1,2…） | srv_prod / x.x.x.x |

**双栈约定**：多技术栈项目的命令类占位符按 stack 拆分——推荐 `{{TEST_CMD_GO}}` / `{{TEST_CMD_WEB}}`、`{{BUILD_CMD_GO}}` / `{{BUILD_CMD_WEB}}`（冒烟脚本与 settings.json allow 分段引用）；简单场景可用 `&&` 串联单占位符。

**凭据类占位符（不做全局替换）**：`{{DB_PASSWORD}}`、`{{JWT_SECRET}}`、`{{SMTP_AUTH_CODE}}` 等仅存在于 `credentials.local.md(.example)` 映射表中，按项目增删行；文档/代码中永远保留占位符形态，真实值只写入被 gitignore 的 `credentials.local.md`。

## 兜底与升级

- 模板文件的改进**只回填本模板包**（并在「模板变更记录」记一行），不直接改已复制项目——已复制项目对照变更记录自行升级
- 项目 `CLAUDE.md` 的「基于模板 vX.Y」字段用于识别项目所用模板版本
- 旧版 Trae IDE（仅支持 `.trae/rules/`）的兜底写法见 `MIGRATION-NOTES.md`
