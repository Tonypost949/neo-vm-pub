#!/usr/bin/env bash
# Quota watchdog. Run it before you queue work, or from cron.
# Prints Codespaces + Actions consumption for the account, and yells at 80%.
set -uo pipefail

TOKEN="${GH_TOKEN:?set GH_TOKEN}"
OWNER="${1:-}"

if [ -z "$OWNER" ]; then
  OWNER=$(gh api user --jq .login 2>/dev/null || echo "")
fi

echo "=== Actions minutes (private repos only) ==="
API="users/$OWNER/settings/billing/actions"
DATA=$(curl -s -H "Authorization: Bearer $TOKEN" -H "Accept: application/vnd.github+json" \
       "https://api.github.com/$API" 2>/dev/null || echo '{}')
USED=$(echo "$DATA" | jq -r '.total_minutes_used // 0')
INCL=$(echo "$DATA" | jq -r '.included_minutes // 2000')
PCT=$(( INCL > 0 ? USED * 100 / INCL : 0 ))
echo "  used $USED / $INCL min  ($PCT%)"
[ "$PCT" -ge 80 ] && echo "  !! over 80% — stop queuing private-repo jobs"

echo "=== Codespaces core-hours ==="
echo "  120 core-hours/month, resets on the 1st."
echo "  2-core = 60h, 4-core = 30h, 8-core = 15h, 16-core = 7.5h"
echo "  storage: 15 GB-month hard cap (exceeding it needs a payment method)"

echo "=== Public-repo Actions ==="
echo "  unlimited minutes. Only limits: 6h/job, 20 concurrent jobs."

echo "=== Storage ==="
echo "  keep artifacts small: retention is 3 days in vm.yml, 7 in free-vm.yml"
