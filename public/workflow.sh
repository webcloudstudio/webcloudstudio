#!/usr/bin/env bash
# Run this script with your specifications directory and a new project name.
# For example, run bash workflow.sh ./specs MyApp.
set -euo pipefail
inputs=${1:?Supply the directory containing your specifications}
app=${2:-MyApp}

# Initialize the project workspace. Import copies your notes, images and
# specifications into the blueprint/sources directory.
drydock init "$app"
drydock import "$app" "$inputs"

# Analyze breaks the requirements into stories in ANALYSIS.md and records project
# success criteria in SEA_TRIALS.md. Resolve any questions in BLOCKERS.md before planning.
drydock analyze "$app"

# Plan writes the stories and acceptance criteria into Blueprints and the database
# design into DATABASE.md when needed. MANIFEST.md sets the build order.
drydock plan "$app"

# Pretest the acceptance criteria. If a check fails, Drydock attempts a repair
# and verifies the criteria again before building.
if ! drydock plan verify "$app"; then
    drydock plan repair "$app"
    drydock plan verify "$app"
fi

# While MANIFEST.md has work ready, try the build up to three times. Build writes
# the application code and runs acceptance tests after each step. If a step fails,
# Diagnose can add or repair acceptance criteria to guide the next attempt.
attempt=0
while drydock status "$app" --ready; do
    if (( attempt >= 3 )); then
        echo "Build stopped after three attempts." >&2
        exit 1
    fi
    (( ++attempt ))
    drydock build "$app" || drydock diagnose "$app" --apply
done

# Check that every step in MANIFEST.md is complete. If a blocker prevents the
# remaining work from running, the script stops before scoring.
drydock status "$app" --check

# Run the acceptance checks, then have the LLM score the working application
# against SEA_TRIALS.md. Read the release verdict in SCORECARD.md.
drydock score release "$app"
