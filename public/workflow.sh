#!/usr/bin/env bash
# Run with a configured Drydock CLI and a new target.
# Example: bash workflow.sh ./specs MyApp
set -euo pipefail
inputs=${1:?Supply the directory containing your specifications}
app=${2:-MyApp}

# Create the workspace and import notes, images and specifications.
drydock init "$app"
drydock import "$app" "$inputs"

# Identify stories and blockers. Resolve open questions before planning.
drydock analyze "$app"
drydock plan "$app"

# Check the acceptance criteria. Repair once and verify again if needed.
if ! drydock plan verify "$app"; then
    drydock plan repair "$app"
    drydock plan verify "$app"
fi

# Build ready work. Diagnose a failed attempt before retrying.
attempt=0
while drydock status "$app" --ready; do
    if (( attempt >= 3 )); then
        echo "Build stopped after three attempts." >&2
        exit 1
    fi
    (( ++attempt ))
    drydock build "$app" || drydock diagnose "$app" --apply
done

# No ready work can also mean a blocker. Require completion first.
drydock status "$app" --check

# Run the release gate, including the model's review of the requirements.
drydock score release "$app"
