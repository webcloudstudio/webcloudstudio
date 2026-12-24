#!/usr/bin/env bash
# Script Header 
set -euo pipefail
inputs=${1:?Supply the directory containing your specifications}
app=${2:-MyApp}

## Workflow Wrapper Command 
# drydock run builder - run the steps below for a new project.
# - on restart it will skip completed stages.
drydock run builder "$app" --indir "$inputs" --max-build-passes 3

## What 'drydock run builder' Does
# drydock init - create the project workspace.
# drydock import - copy input notes, images and specifications into workspace
#> drydock init "$app"
#> drydock import "$app" "$inputs" --format markdown

# drydock analyze - decompose requirements into stories 
#   Output in ANALYSIS.md.
#   Project success criteria in SEA_TRIALS.md.
#   If BLOCKERS.md exists, must be resolved the issue before continuing.
#   Questionaires on Unclear 
#> drydock analyze "$app"

# drydock plan - create Blueprints, acceptance criteria and the build graph (MANIFEST.md).
#> drydock plan "$app"

# Pretest AC. Repair failed criteria Stop if not repairable. 
#> if ! drydock plan verify "$app"; then
#>     drydock plan repair "$app" || true
#>     drydock plan verify "$app" || exit 1
#> fi

# Record build status before the first build pass.
#> drydock build status "$app"

# Loop while there is buildable work (3x max).
#   - On Error, Diagnose to adds acceptance criteria.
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
# Check that steps in MANIFEST.are is complete 
# Exit 1 (incomplete) or 2 (blocked) stops the driver script.
drydock status "$app" --check

# Run acceptance criteria against the finished code.
# Exit 1 if fail to stop the driver script.
drydock score ac "$app"

# Run LLM score of Project Acceptance criteria
# Exit 1 if fail to stop the driver script.
drydock score release "$app"
