#!/usr/bin/env bash
set -euo pipefail

PLAN="docs/beijing-4d3n-plan.md"

# 结构：文件存在且包含逐日小节与必备小节
test -f "$PLAN"
grep -q '^## ' "$PLAN"
grep -Eq '^###? *Day *1|^###? *第 *1 *天' "$PLAN"
grep -Eq '^###? *Day *2|^###? *第 *2 *天' "$PLAN"
grep -Eq '^###? *Day *3|^###? *第 *3 *天' "$PLAN"
grep -Eq '^###? *Day *4|^###? *第 *4 *天' "$PLAN"
grep -q '预约' "$PLAN"
grep -q '预算' "$PLAN"
grep -q '备选' "$PLAN"

# 内容深度：字节数与列表条目下限
test "$(wc -c < "$PLAN")" -ge 2000
test "$(grep -c '^- ' "$PLAN")" -ge 20
grep -q '交通' "$PLAN"
grep -q '餐饮' "$PLAN"

# 索引：README 链接
grep -q 'docs/beijing-4d3n-plan.md' README.md

# 一致性：标题天数、逐日小节数量、预算合计
grep -q '4天3晚' "$PLAN"
test "$(grep -Ec '^###? *(Day|第) *[1-4] *(天)?' "$PLAN")" -eq 4
grep -Eq '合计|总计' "$PLAN"

# 借鉴内容：主题线路、住宿片区、预算档位与来源时效
grep -q '主题分档' "$PLAN"
grep -q '文艺小众线' "$PLAN"
grep -q '住宿片区' "$PLAN"
grep -q '望京' "$PLAN"
grep -q '穷游基准' "$PLAN"
grep -q '舒适版' "$PLAN"
grep -q '来源与时效' "$PLAN"
grep -q '2026' "$PLAN"

echo "beijing plan checks passed"
