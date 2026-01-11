#!/usr/bin/env bash
set -euo pipefail

# Exercise 01: Your First Git Repository
# This script creates a clean directory for the exercise

EXERCISE_DIR="exercise-work"

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

printf "%b\n" "${BLUE}========================================${NC}"
printf "%b\n" "${BLUE}Exercise 01: Your First Git Repository${NC}"
printf "%b\n" "${BLUE}========================================${NC}"
echo ""

# Clean previous attempts
if [ -d "$EXERCISE_DIR" ]; then
    printf "%b\n" "${YELLOW}Cleaning previous exercise attempt...${NC}"
    rm -rf "$EXERCISE_DIR"
    echo "Previous exercise directory removed."
    echo ""
fi

# Create fresh directory
echo "Creating exercise directory..."
mkdir -p "$EXERCISE_DIR"
echo "Directory created: $EXERCISE_DIR/"
echo ""

# Success message
printf "%b\n" "${GREEN}========================================${NC}"
printf "%b\n" "${GREEN}Setup complete!${NC}"
printf "%b\n" "${GREEN}========================================${NC}"
echo ""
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
