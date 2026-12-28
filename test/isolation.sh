#!/usr/bin/env bash
set -euo pipefail
[[ "$TRIAL" =~ ^[a-f0-9]{12}$ ]]
[[ "$ROLE" =~ ^test-[1-4]$ ]]
test "$RUNNER_NAME" = "kiln-$ROLE-$TRIAL"
test "$(cat "$HOME/kiln-checkpoint")" = "sprite-kiln-test-base"
test ! -e "$HOME/kiln"
sprite-env connectors list | jq -e '.connections == []' >/dev/null
sprite-env discover | jq -e '.service_grants == [] and .service_grants_truncated == false' >/dev/null

# Each fork uses the same path. Any shared writes would change the value.
marker="$HOME/kiln-job-marker"
test ! -e "$marker"
printf '%s\n' "$RUNNER_NAME" >"$marker"
npm test
echo "Holding the marker for 45 seconds while the other forks run."
sleep 45
test "$(cat "$marker")" = "$RUNNER_NAME"
printf '### %s\nThe tests passed. The marker stayed private. No Sprite connectors or service grants were available.\n' "$RUNNER_NAME" >>"$GITHUB_STEP_SUMMARY"
