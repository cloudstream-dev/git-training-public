#!/usr/bin/env bash
set -euo pipefail

EXERCISE_DIR="exercise-work"
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

printf "%b\n" "${BLUE}========================================${NC}"
printf "%b\n" "${BLUE}Exercise 13: Reflog Recovery${NC}"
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

echo "Creating initial commits..."
cat > README.md << 'EOF'
# CloudStream Project

This is a CloudStream development project.
EOF

git add README.md
git commit -q -m "docs: add README"

cat > app.js << 'EOF'
console.log('CloudStream Application');

function start() {
    console.log('Application started');
}

start();
EOF

git add app.js
git commit -q -m "feat(app): initial application"

echo "Creating feature branch with important work..."
git switch -q -c feature/analytics

cat > analytics.js << 'EOF'
function trackEvent(eventName, data) {
    console.log('Tracking event:', eventName, data);
    // Send to analytics service
}

function trackPageView(page) {
    console.log('Page view:', page);
}

module.exports = { trackEvent, trackPageView };
EOF

git add analytics.js
git commit -q -m "feat(analytics): add event tracking"

cat > dashboard.js << 'EOF'
const analytics = require('./analytics');

function renderDashboard() {
    analytics.trackPageView('dashboard');
    console.log('Rendering dashboard...');
}

module.exports = { renderDashboard };
EOF

git add dashboard.js
git commit -q -m "feat(dashboard): add analytics integration"

cat >> analytics.js << 'EOF'

function trackUserAction(action) {
    console.log('User action:', action);
    // Advanced tracking logic
}

module.exports = { trackEvent, trackPageView, trackUserAction };
EOF

git add analytics.js
git commit -q -m "feat(analytics): add user action tracking"

# Store the SHA of the complete work
COMPLETE_SHA=$(git rev-parse HEAD)

echo ""
printf "%b\n" "${YELLOW}Simulating accidental hard reset...${NC}"
echo "  (This is where you 'lose' your work)"
echo ""

# Simulate accidental reset to main
git reset --hard main -q

printf "%b\n" "${RED}========================================${NC}"
printf "%b\n" "${RED}OH NO! Work appears lost!${NC}"
printf "%b\n" "${RED}========================================${NC}"
echo ""
echo "Current state:"
echo "  • Branch: feature/analytics"
echo "  • Only 2 commits visible in git log"
echo "  • analytics.js and dashboard.js are gone!"
echo "  • 3 commits of work appear to be lost"
echo ""
echo "But don't panic! The commits still exist in the reflog."
echo ""
echo "Your task:"
echo "1. Run 'git reflog' to see all HEAD movements"
echo "2. Find the SHA before the reset (look for 'user action tracking')"
echo "3. Recover using: git reset --hard <SHA>"
echo "4. Or safer: git branch recovery <SHA>"
echo "5. Verify all files are back"
echo ""
printf "%b\n" "${GREEN}Hint: The lost commit SHA is: ${COMPLETE_SHA:0:7}${NC}"
echo "  (But practice finding it in the reflog!)"
echo ""
echo "When complete, run: ./verify.sh"
echo ""
