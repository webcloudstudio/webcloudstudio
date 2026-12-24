#!/usr/bin/env bash
# Run bash workflow.sh ./specs MyApp to build and score an application.
# An existing project resumes from its recorded state.
set -euo pipefail
inputs=${1:?Supply the directory containing your specifications}
app=${2:-MyApp}

# Init creates the project workspace and records the project in METADATA.md.
#> drydock init "$app"

# Import copies your specifications into blueprint/sources/.
# The builder imports each input in order only if the project has no sources.
#> drydock import "$app" "$inputs" --format markdown

# Analyze breaks the requirements into stories in ANALYSIS.md.
# It records the release criteria in SEA_TRIALS.md. If the run stops,
# read BLOCKERS.md and resolve the outstanding questions before resuming.
#> drydock analyze "$app"

# Plan creates the Blueprints and their acceptance criteria.
# MANIFEST.md lists the build steps and the dependencies between them.
#> drydock plan "$app"

# Before the first build, Verify checks that the acceptance criteria can run.
# The application does not have to pass them yet.
#> drydock plan verify "$app"

# If verification fails, the builder repairs the plan once and checks it again.
# If the criteria still cannot run, the builder stops before building any code.
#> drydock plan repair "$app"
#> drydock plan verify "$app"

# Build status records the state of the project after plan verification.
#> drydock build status "$app"

# Each pass starts here. Status checks for scheduled work whose dependencies
# are complete. If nothing is ready, the builder checks for completion below.
#> drydock status "$app" --ready

# If work is ready, Build implements the steps and checks their acceptance
# criteria. Build uses the configured repair limit for each step.
# After a successful pass, the builder checks for ready work again.
#> drydock build "$app"

# When no work is ready, Status checks whether the Manifest is complete.
# An empty list of ready steps can also mean that the build has stalled.
#> drydock status "$app" --check

# If Build fails or progress stalls, Diagnose can add or repair acceptance
# criteria. After a successful repair, the builder checks for ready work again.
# It stops if diagnosis fails or the retry limit is reached.
#> drydock diagnose "$app" --apply

# Build status records the final state after the build loop ends.
# The builder reports success only when the project is complete.
#> drydock build status "$app"

# This one command runs the steps above. This example allows three build
# passes. The builder skips completed stages when you resume the project.
drydock run builder "$app" --indir "$inputs" --max-build-passes 3

# After the builder succeeds, this script checks completion and asks the
# release grader to evaluate the working application against SEA_TRIALS.md.
# The builder itself stops before scoring.
drydock status "$app" --check
drydock score release "$app"
