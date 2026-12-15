#!/bin/sh
# 敏感信息扫描 —— 对应 rules/common/security-check.md §二 的 8 条 grep 电池（可执行版）
# 用法:
#   sh scripts/security-scan.sh          # 扫 git diff --staged（G1 门禁：提交前扫描，默认）
#   sh scripts/security-scan.sh HEAD     # 扫 git diff HEAD（工作区 vs 最近提交）
#   sh scripts/security-scan.sh --all    # 全仓基线扫描（首次 / 月度）
# 退出码: 0 = SECURITY SCAN PASS；1 = 有命中（命中项逐条判定，豁免项须列给用户确认 C2）
set -u

MODE="${1:-staged}"
HITS=0

# scan <label> <pattern> [i]
scan() {
  label="$1"; pat="$2"; ci="${3:-}"
  if [ "$MODE" = "--all" ]; then
    if [ -n "$ci" ]; then
      out=$(git grep -nEi -e "$pat" -- . ':(exclude)*rules/common/security-check.md' 2>/dev/null || true)
    else
      out=$(git grep -nE -e "$pat" -- . ':(exclude)*rules/common/security-check.md' 2>/dev/null || true)
    fi
  else
    if [ "$MODE" = "HEAD" ]; then
      diff=$(git diff HEAD || true)
    else
      diff=$(git diff --staged || true)
    fi
    if [ -n "$ci" ]; then
      out=$(printf '%s\n' "$diff" | grep -niE -- "$pat" || true)
    else
      out=$(printf '%s\n' "$diff" | grep -nE -- "$pat" || true)
    fi
  fi
  if [ -n "$out" ]; then
    printf '[HIT] %s\n%s\n\n' "$label" "$out"
    HITS=$((HITS + 1))
  fi
}

scan "① 私钥 / 64 位 hex（含 0x 前缀）" '\b(0x)?[0-9a-fA-F]{64}\b'
scan "② 助记词（连续 12+ 个英文单词）" '\b([a-z]{3,8}[[:space:]]+){11,}[a-z]{3,8}\b'
scan "③ 密钥/密码/令牌赋值字面量" "(password|passwd|secret|token|api[_-]?key|privatekey|mnemonic)[[:space:]]*[:=][[:space:]]*[\"'][^\"']{4,}[\"']" i
scan "④ 常见云厂商凭据前缀" '(AKIA[0-9A-Z]{16}|sk-[A-Za-z0-9]{20,}|AIza[0-9A-Za-z_-]{35})'
scan "⑤ 含凭据的 URL" '(v3/[0-9a-fA-F]{8,}|https?://[^/@[:space:]]+:[^/@[:space:]]+@)'
scan "⑥ 日志语句携带敏感变量" '(log|logger|LOG)\.(trace|debug|info|warn|error)\(.*(privateKey|mnemonic|password|secret|credential|signed|signature|rawTransaction)'
scan "⑦ 构造器/探针字段携带敏感键" "\.with\([\"'](privateKey|mnemonic|password|secret|credential)"
scan "⑧ 控制台/异常泄漏签名材料" '(System\.out|printStackTrace|console\.log).*(hex|signed|raw)'

if [ "$HITS" -gt 0 ]; then
  echo "SECURITY SCAN FAIL：$HITS 类命中 —— 逐条判定（豁免仅限公开开发密钥/脱敏测试假值，须列给用户确认 C2）"
  exit 1
fi
echo "SECURITY SCAN PASS"
exit 0
