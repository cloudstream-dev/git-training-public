#!/usr/bin/env bash
set -euo pipefail

# Exercise 01: Your First Git Repository
# This script creates a clean directory for the exercise

# Source the common library
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../../../lib/common.sh
source "$SCRIPT_DIR/../../../lib/common.sh"

EXERCISE_DIR="exercise-work"

# Cleanup function for trap handler
cleanup() {
    # No temp resources to clean in this basic setup
    :
}

# Setup cleanup trap
setup_cleanup_trap cleanup

print_section_header "Exercise 01: Your First Git Repository"

# Clean previous attempts
if [ -d "$EXERCISE_DIR" ]; then
    warn "Cleaning previous exercise attempt..."

    # Validate safe deletion before proceeding
    validate_safe_delete "$EXERCISE_DIR"

    rm -rf "$EXERCISE_DIR"
    echo "Previous exercise directory removed."
    echo ""
fi

# Create fresh directory
echo "Creating exercise directory..."
mkdir -p "$EXERCISE_DIR"
info "Directory created: $EXERCISE_DIR/"
echo ""

# Success message
print_success_summary 1 1

echo "Next steps:"
echo "1. cd $EXERCISE_DIR"
echo "2. Follow the instructions in README.md"
echo "3. Initialize your Git repository"
echo "4. Configure Git with your identity"
echo "5. Create commits following CloudStream conventions"
echo ""
echo "Your task: Initialize a Git repository, configure it, and make 3+ well-formatted commits."
echo ""
echo "When complete, return to this directory and run: ./verify.sh"
echo ""
