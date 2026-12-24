#!/usr/bin/env bash
# Script  bash workflow.sh ./specs MyApp
# Arg 1 - specifications directory
# Arg 2 - project name
set -euo pipefail
inputs=${1:?Supply the directory containing your specifications}
app=${2:-MyApp}

## Run the Builder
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

# Loop up to 3 build passes.
#   Build the scheduled steps and test their acceptance criteria.
#   If nothing is ready, check that every build step is complete.
#   If Build fails or progress stalls, Diagnose adds or repairs acceptance
#   criteria. Check for buildable work again after the repair.
#> passes=0
#> repairs=0
#> while true; do
#>     if drydock status "$app" --ready; then
#>         (( passes < 3 )) || exit 1
#>         (( ++passes ))
#>         if drydock build "$app"; then
#>             continue  # Success. Check for more work.
#>         fi
#>     elif drydock status "$app" --check; then
#>         break         # All steps are complete.
#>     fi
#>     # Build failed or unfinished work is stalled.
#>     (( repairs < 3 )) || exit 1
#>     (( ++repairs ))
#>     drydock diagnose "$app" --apply || exit 1
#> done

# Record build status at the end of the build loop.
#> drydock build status "$app"

## Score the Working Application
# score ac - rerun all programmatic acceptance criteria against the finished code.
#   Write the results to SOUNDINGS.md. Stop on a failed criterion.
drydock score ac "$app"

# score release - run the full acceptance gate if configured.
#   Have the LLM score the application against SEA_TRIALS.md.
#   Record the release verdict in SCORECARD.md.
drydock score release "$app"
