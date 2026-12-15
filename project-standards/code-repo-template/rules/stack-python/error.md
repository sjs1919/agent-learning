# 错误处理规则（Python）

- 🚫 严禁「打日志然后丢弃」：异常必须向上传播（`raise ... from e`）或返回明确错误结构，上层无感知即缺陷
- 🚫 禁止 `except Exception: pass` 吞异常
- 错误信息用中文，专有名词保留英文
- 业务错误定义显式异常类/错误码（如 `BusinessError(code, message)`），禁止裸字符串比较
- API 层统一异常处理器：业务异常 → 统一响应结构；未捕获异常 → 5xx 且日志带 trace_id
