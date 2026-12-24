#!/usr/bin/env bash
# Script  workflow.sh ./specs <MyApp>
# Arg 1 - specifications directory
# Arg 2 - project name
set -euo pipefail
inputs=${1:?Supply the directory containing your specifications}
app=${2:-MyApp}

# init - create the project workspace.
# import - copies your notes, images and specifications into the workspace
drydock init "$app"
drydock import "$app" "$inputs"

# analyze - decompose requirements into stories
#  - ANALYSIS.md,  success criteria in SEA_TRIALS.md.
#  - if BLOCKERS.md exists, edit to resolve the issue.
drydock analyze "$app"

# plan - create Blueprints, acceptance criteria, and the build graph (MANIFEST.md)
drydock plan "$app"

# Pretest acceptance criteria, classify, repair failed
if ! drydock plan verify "$app"; then
    drydock plan repair "$app"
    drydock plan verify "$app"
fi

# Loop up to 3 times
#   While there is buildable work
#     drydock build
#     if error: diagnose adds or repairs acceptance criteria
attempt=0
while drydock status "$app" --ready; do
    if (( attempt >= 3 )); then
        echo "Build stopped after three attempts." >&2
        exit 1
    fi
    (( ++attempt ))
    drydock build "$app" || drydock diagnose "$app" --apply
done

# Check that every build step is complete.
drydock status "$app" --check

# LLM score the working application
drydock score release "$app"
