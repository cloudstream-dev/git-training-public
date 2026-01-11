#!/usr/bin/env bash
set -euo pipefail

EXERCISE_DIR="exercise-work"
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

printf "%b\n" "${BLUE}========================================${NC}"
printf "%b\n" "${BLUE}Exercise 04: Simple Merge${NC}"
printf "%b\n" "${BLUE}========================================${NC}"
echo ""

if [ -d "$EXERCISE_DIR" ]; then
    printf "%b\n" "${YELLOW}Cleaning previous exercise attempt...${NC}"
    rm -rf "$EXERCISE_DIR"
    echo ""
fi

echo "Creating exercise directory..."
mkdir -p "$EXERCISE_DIR"
cd "$EXERCISE_DIR"

echo "Initializing Git repository..."
git init -q -b main
git config user.name "Exercise User"
git config user.email "exercise@cloudstream.dev"

echo "Creating commits on main..."
echo "# CloudStream App" > README.md
git add README.md
git commit -q -m "docs(readme): add project readme"

echo "console.log('App initialized');" > app.js
git add app.js
git commit -q -m "feat(app): add main application file"

echo "Creating feature branch with new commits..."
git switch -q -c feature/user-profile

echo "function getUserProfile(id) { return {}; }" > profile.js
git add profile.js
git commit -q -m "feat(profile): add user profile function"

echo "function updateProfile(id, data) { return true; }" > profile-update.js
git add profile-update.js
git commit -q -m "feat(profile): add profile update function"

git switch -q main
cd ..

printf "%b\n" "${GREEN}========================================${NC}"
printf "%b\n" "${GREEN}Setup complete!${NC}"
printf "%b\n" "${GREEN}========================================${NC}"
echo ""
echo "Repository state:"
echo "  • main branch: 2 commits"
echo "  • feature/user-profile branch: 4 commits (ready to merge)"
echo ""
echo "Your task:"
echo "1. Switch to main branch"
echo "2. Merge feature/user-profile (should be fast-forward)"
echo "3. Delete the feature branch after merging"
echo ""
echo "When complete, run: ./verify.sh"
echo ""
