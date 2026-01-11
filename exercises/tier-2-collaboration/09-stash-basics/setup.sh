#!/usr/bin/env bash
set -euo pipefail

EXERCISE_DIR="exercise-work"
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

printf "%b\n" "${BLUE}========================================${NC}"
printf "%b\n" "${BLUE}Exercise 09: Stash Basics${NC}"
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

echo "Creating initial committed state..."
cat > app.js << 'EOF'
console.log('CloudStream App');
function main() {
    init();
}
EOF

git add app.js
git commit -q -m "feat(app): add main application"

cat > utils.js << 'EOF'
function formatDate(date) {
    return date.toISOString();
}
EOF

git add utils.js
git commit -q -m "feat(utils): add date formatting utility"

echo "Creating uncommitted changes (work in progress)..."
cat > feature.js << 'EOF'
// Work in progress - implementing new feature
function newFeature() {
    // TODO: Complete implementation
    console.log('Feature under development');
}
EOF

cat >> app.js << 'EOF'

// Adding feature integration (incomplete)
// TODO: Wire up newFeature()
EOF

cd ..

printf "%b\n" "${GREEN}========================================${NC}"
printf "%b\n" "${GREEN}Setup complete!${NC}"
printf "%b\n" "${GREEN}========================================${NC}"
echo ""
echo "Repository state:"
echo "  • 2 committed files: app.js, utils.js"
echo "  • Uncommitted changes: new feature.js, modified app.js"
echo "  • Work in progress (not ready to commit)"
echo ""
echo "Scenario: Urgent bug fix needed! But you have uncommitted work..."
echo ""
echo "Your task:"
echo "1. Stash your uncommitted changes"
echo "2. Create bugfix/urgent-fix branch and make a commit"
echo "3. Return to feature work and apply stash"
echo "4. Complete and commit the feature"
echo ""
echo "When complete, run: ./verify.sh"
echo ""
