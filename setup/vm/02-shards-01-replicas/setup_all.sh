#!/bin/bash

# Master script to run all setup steps for ClickHouse cluster
# This script runs all steps (1-6) in sequence

set -e  # Exit on any error

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

# Store the setup directory - all steps will run from here
SETUP_DIR="$SCRIPT_DIR"

echo "=========================================="
echo "ClickHouse Cluster Setup - Running All Steps"
echo "=========================================="
echo ""

# Function to run a step script
# Note: Each script runs in its own subshell, so:
#   - Scripts that use 'cd cluster_2S_1R' work within their own subshell
#   - Scripts that use 'cluster_2S_1R/...' paths work from the setup directory
#   - cd commands in one script don't affect subsequent scripts (which is correct)
run_step() {
    local step_num=$1
    local step_file="${SETUP_DIR}/steps/${step_num}.sh"

    if [ ! -f "$step_file" ]; then
        echo "ERROR: Step file $step_file not found!"
        exit 1
    fi

    echo "----------------------------------------"
    echo "Running Step $step_num: steps/${step_num}.sh"
    echo "Working directory: $SETUP_DIR"
    echo "----------------------------------------"

    # Run the script from the setup directory
    # Using absolute path ensures we always run from the correct location
    (cd "$SETUP_DIR" && bash "$step_file")

    if [ $? -eq 0 ]; then
        echo "✓ Step $step_num completed successfully"
        echo ""
    else
        echo "✗ Step $step_num failed!"
        exit 1
    fi
}

# Run all steps in sequence
run_step 1
run_step 2
run_step 3
run_step 4
run_step 5
run_step 6

echo "=========================================="
echo "All setup steps completed successfully!"
echo "=========================================="
echo ""
echo "Next steps:"
echo "1. Review the configuration files in cluster_2S_1R/fs/volumes/"
echo "2. Start the cluster with: docker-compose up -d"
echo "3. Check logs with: docker-compose logs -f"
echo ""
