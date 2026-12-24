#!/usr/bin/env bash
# Run bash workflow.sh ./specs MyApp.
# Use a new project name for a fresh build. An existing project resumes from its recorded state.
set -euo pipefail
inputs=${1:?Supply the directory containing your specifications}
app=${2:-MyApp}

# The builder runs the following steps. It creates the workspace and imports the specifications into blueprint/sources/ when no sources exist.
#> drydock init "$app"
#> drydock import "$app" "$inputs"

# Analyze writes the stories to ANALYSIS.md and the release criteria to SEA_TRIALS.md. Resolve any issues in BLOCKERS.md before continuing.
#> drydock analyze "$app"

# Plan creates the Blueprints and records the steps and their dependencies in MANIFEST.md.
#> drydock plan "$app"

# The builder checks that the acceptance criteria can run. If verification fails, it repairs the plan once and verifies it again.
#> drydock plan verify "$app"
#> # On failure
#> drydock plan repair "$app"
#> drydock plan verify "$app"

# While work is ready, Build implements the scheduled steps and checks their acceptance criteria. If a build fails, Diagnose can add or repair criteria before another pass.
#> drydock status "$app" --ready
#> drydock build "$app"
#> # On failure
#> drydock diagnose "$app" --apply

# This command runs the steps above. It allows up to three build passes and stops if the build remains incomplete.
drydock run builder "$app" --indir "$inputs" --max-build-passes 3

# Confirm that the Manifest is complete before scoring the working application against the release criteria.
drydock status "$app" --check
drydock score release "$app"
