#!/usr/bin/env bash
# Script  bash workflow.sh ./specs MyApp
# Arg 1 - specifications directory
# Arg 2 - project name
set -euo pipefail
inputs=${1:?Supply the directory containing your specifications}
app=${2:-MyApp}

## Wrapper Command To Run The Below Complete workflow
# run builder - run the steps below for a new project.
# On restart, skip completed stages.
drydock run builder "$app" --indir "$inputs" --max-build-passes 3

## What 'drydock run builder' Does
# init - create the project workspace.
# import - copy your notes, images and specifications into blueprint/sources/.
#> drydock init "$app"
#> drydock import "$app" "$inputs" --format markdown

# analyze - decompose requirements into stories in ANALYSIS.md.
#   Record success criteria in SEA_TRIALS.md.
#   If BLOCKERS.md exists, resolve the issue before continuing.
#> drydock analyze "$app"

# plan - create Blueprints, acceptance criteria and the build graph (MANIFEST.md).
#> drydock plan "$app"

# Pretest the acceptance criteria. If verification fails, repair the
# failed criteria once. Stop if they still cannot run.
#> if ! drydock plan verify "$app"; then
#>     drydock plan repair "$app" || true
#>     drydock plan verify "$app" || exit 1
#> fi

# Record build status before the first build pass.
#> drydock build status "$app"

# Loop up to 3 times while there is buildable work.
# If Build fails, Diagnose adds or repairs acceptance criteria.
#> attempt=0
#> while drydock status "$app" --ready; do
#>     if (( attempt >= 3 )); then
#>         echo "Build stopped after three attempts." >&2
#>         exit 1
#>     fi
#>     (( ++attempt ))
#>     drydock build "$app" || drydock diagnose "$app" --apply
#> done

# Stop if the Manifest is incomplete or blocked. Record status on success.
#> drydock status "$app" --check
#> drydock build status "$app"

## Final Build Validation
# No buildable work can mean the project is complete or blocked.
# Check that every step in MANIFEST.md is complete before scoring.
# Exit 1 (incomplete) or 2 (blocked) stops the driver script.
drydock status "$app" --check

# Run all programmatic acceptance criteria against the finished code.
# Write the results to SOUNDINGS.md. A failed AC exits 1 and stops
# the driver script before release scoring. UNVERIFIED alone does not.
drydock score ac "$app"

# Run the full acceptance gate if configured. Have the LLM score
# the application against SEA_TRIALS.md. Write the verdict to SCORECARD.md.
# A failed release or grading error exits 1.
drydock score release "$app"
