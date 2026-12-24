#!/usr/bin/env bash
# Standard Script Header - exit on command failures.
# Any program return code != 0 will stop the batch
set -euo pipefail
inputs=${1:?Supply the directory containing your specifications}
app=${2:-MyApp}

## Workflow Wrapper Command 
# drydock run builder 
#  - wrapper to run steps listed below and exit on error
#  - on restart it continues
drydock run builder "$app" --indir "$inputs" --max-build-passes 3

## What 'drydock run builder' Does
# 
# drydock init - create the project workspace.
# drydock import - copy input notes, images and specifications into workspace
#> drydock init "$app"
#> drydock import "$app" "$inputs" --format markdown

# drydock analyze - decompose requirements into stories 
# 
# Story List in ANALYSIS.md.
# Project success criteria in SEA_TRIALS.md.
# If BLOCKERS.md, resolve before continuing.
# Questionaires for LLM Direction Clarity
#> drydock analyze "$app"

# drydock plan 
#
# create Blueprints
# create acceptance criteria 
# manage the build graph (MANIFEST.md).
#> drydock plan "$app"

# Acceptance Criteria Workflow
#
# Pretest AC and categorize them
# Repair failed AC that meet specific failure types
# Stop if not repairable. 
#> if ! drydock plan verify "$app"; then
#>     drydock plan repair "$app" || true
#>     drydock plan verify "$app" || exit 1
#> fi

# Record build status before the first build pass.
#> drydock build status "$app"

# Build Loop 
#
#   Loop up to 3x while there is buildable work 
#   diagnose repairs failed runs by adding AC
#   Build step retry loops steps if progress is made 
#   Build step retry appends status/context to prompt 
#   On Error, Diagnose to adds acceptance criteria.
#> attempt=0
#> while drydock status "$app" --ready; do
#>     if (( attempt >= 3 )); then
#>         echo "Build stopped after three attempts." >&2
#>         exit 1
#>     fi
#>     (( ++attempt ))
#>     drydock build "$app" || drydock diagnose "$app" --apply
#> done

## Final Build Validation

# Stop if the build is incomplete or blocked. 
# Error Exit will fail the driver script.
#> drydock status "$app" --check

# Run acceptance criteria against the finished code.
# Error Exit will fail the driver script.
#> drydock score ac "$app"

# Run LLM score of Project Acceptance criteria
# Error Exit will fail the driver script.
#> drydock score release "$app"
