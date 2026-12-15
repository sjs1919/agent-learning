# 运维与构建规则（Python）

- Python 版本锁定（如 3.11），依赖锁定在 `requirements.txt` 并提交 lock（或 `pyproject.toml` + lock 文件）；依赖增删走审批
- 构建/运行容器化（Dockerfile 多阶段构建 + 健康检查）；compose 必须带健康检查
- 提供 `/health` 端点；优雅关闭（处理 SIGTERM，等待在途请求/任务）
- 配置全部环境变量注入，敏感值不入库（`credentials.local.md` / 环境变量）
- 日志统一输出 stdout/stderr（容器友好）
- 服务器操作读/写边界：读直接执行，写必须先问用户（`common/server-approval.md`）
