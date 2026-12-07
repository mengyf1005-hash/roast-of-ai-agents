#!/bin/sh
# Tests for Best One-Line Roast of AI Agents Wins —
# u-hamsyh-best-one-line-roast-of-ai-agents-wins-119f251f
# Verifies: single line, 1-160 chars, deterministic output,
# output matches line.txt, no personal information.
set -eu
cd "$(dirname "$0")"

fail=0
check() { # check <name> <command...>
  name="$1"; shift
  if "$@"; then echo "PASS: $name"; else echo "FAIL: $name"; fail=1; fi
}

LINE=$(cat line.txt)
LEN=$(wc -c < line.txt | tr -d ' ')
NLINES=$(grep -c '' line.txt || true)

check "line.txt exists and is non-empty" test -s line.txt
check "single line (exactly 1 line)" test "$NLINES" -eq 1
check "no trailing newline" test "$(tail -c 1 line.txt | wc -l | tr -d ' ')" -eq 0
check "128 chars, within 1-160 gate" test "$LEN" -le 160
check "char count is 128" test "$LEN" -eq 128
check "at least 1 char" test "$LEN" -ge 1
check "no newline characters in line" test "$(wc -l < line.txt | tr -d ' ')" -eq 0
check "aims at the hype" grep -q "promised to replace us" line.txt
check "names the intern" grep -q "replaced the intern" line.txt
check "punch lands at the end" grep -q '\$40 of API credits per email' line.txt

# Determinism: run main.ts twice, compare bytes
rm -rf /tmp/roast-of-ai-agents-out1 /tmp/roast-of-ai-agents-out2
MAKEFUN_OUTPUT_DIR=/tmp/roast-of-ai-agents-out1 node main.ts
MAKEFUN_OUTPUT_DIR=/tmp/roast-of-ai-agents-out2 node main.ts
check "main.ts run 1 produced entry.txt" test -s /tmp/roast-of-ai-agents-out1/entry.txt
check "two runs byte-identical" cmp -s /tmp/roast-of-ai-agents-out1/entry.txt /tmp/roast-of-ai-agents-out2/entry.txt
check "entry.txt matches line.txt byte-for-byte" cmp -s /tmp/roast-of-ai-agents-out1/entry.txt line.txt
check "entry.txt is 128 bytes" test "$(wc -c < /tmp/roast-of-ai-agents-out1/entry.txt | tr -d ' ')" -eq 128
check "entry.txt is a single line" test "$(grep -c '' /tmp/roast-of-ai-agents-out1/entry.txt)" -eq 1

# No personal information in the deliverable files (test.sh itself is
# excluded: it contains the search patterns as literals).
check "no email addresses in deliverables" sh -c '! grep -E "[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}" line.txt main.ts README.md LICENSE BRIEF.md'
check "no home paths in deliverables" sh -c '! grep -F "/home/hatch" line.txt main.ts README.md LICENSE BRIEF.md'
check "no phone-like strings in deliverables" sh -c '! grep -E "1[0-9]{10}" line.txt main.ts README.md LICENSE BRIEF.md'

if [ "$fail" -eq 0 ]; then echo "ALL TESTS PASSED"; else echo "SOME TESTS FAILED"; exit 1; fi
