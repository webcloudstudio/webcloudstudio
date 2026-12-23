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

# Plan the Build including stories, acceptance criteria, and the database
drydock plan "$app"

# pretest and repair acceptance criteria 
if ! drydock plan verify "$app"; then
    drydock plan repair "$app"
    drydock plan verify "$app"
fi

# Build tries 3 times.  When it fails, diagnose will --apply new Acceptance Criteria to guide the retry 
attempt=0
while drydock status "$app" --ready; do
    if (( attempt >= 3 )); then
        echo "Build stopped after three attempts." >&2
        exit 1
    fi
    (( ++attempt ))
    drydock build "$app" || drydock diagnose "$app" --apply
done

# There should be no ready work if the build worked.  Failure means a blocker exists.
drydock status "$app" --check

# LLM score of project success criteria
drydock score release "$app"
