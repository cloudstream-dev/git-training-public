#!/usr/bin/env bash
set -euo pipefail

EXERCISE_DIR="exercise-work"
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

printf "%b\n" "${BLUE}========================================${NC}"
printf "%b\n" "${BLUE}Exercise 14: Cherry Pick${NC}"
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

echo "Creating production codebase on main..."
cat > app.js << 'EOF'
const auth = require('./auth');

function startApp() {
    console.log('CloudStream App v1.0');
    auth.login();
}

startApp();
EOF

cat > auth.js << 'EOF'
function login() {
    console.log('User logged in');
    // Authentication logic
    setTimeout(() => {
        console.log('Session timeout after 30 minutes');
    }, 1800000); // 30 minutes
}

function logout() {
    console.log('User logged out');
}

module.exports = { login, logout };
EOF

git add app.js auth.js
git commit -q -m "feat(auth): initial authentication system"

cat > config.js << 'EOF'
module.exports = {
    apiUrl: 'https://api.cloudstream.dev',
    timeout: 5000,
    environment: 'production'
};
EOF

git add config.js
git commit -q -m "chore(config): add configuration"

echo "Creating feature branch with mixed commits..."
git switch -q -c feature/user-dashboard

cat > dashboard.js << 'EOF'
function renderDashboard(user) {
    console.log('Loading dashboard for:', user);
    displayWidgets();
}

function displayWidgets() {
    console.log('Displaying widgets...');
}

module.exports = { renderDashboard };
EOF

git add dashboard.js
git commit -q -m "feat(dashboard): add basic dashboard rendering"

# This is the bug fix commit we want to cherry-pick
cat > auth.js << 'EOF'
function login() {
    console.log('User logged in');
    // Authentication logic
    // BUG FIX: Increased timeout from 30 to 60 minutes
    setTimeout(() => {
        console.log('Session timeout after 60 minutes');
    }, 3600000); // 60 minutes - FIXED!
}

function logout() {
    console.log('User logged out');
}

module.exports = { login, logout };
EOF

git add auth.js
git commit -q -m "fix(auth): increase session timeout to 60 minutes

Users were being logged out too frequently with 30-minute timeout.
Increased to 60 minutes to improve user experience.

Fixes: #4521"

# Store the bug fix SHA for display
BUGFIX_SHA=$(git rev-parse HEAD)

cat >> dashboard.js << 'EOF'

function refreshDashboard() {
    console.log('Refreshing dashboard data...');
    renderDashboard(getCurrentUser());
}

function getCurrentUser() {
    return { id: 1, name: 'Test User' };
}

module.exports = { renderDashboard, refreshDashboard };
EOF

git add dashboard.js
git commit -q -m "feat(dashboard): add dashboard refresh functionality"

cat > widgets.js << 'EOF'
function loadWidgets() {
    return [
        { id: 1, type: 'stats' },
        { id: 2, type: 'charts' },
        { id: 3, type: 'notifications' }
    ];
}

module.exports = { loadWidgets };
EOF

git add widgets.js
git commit -q -m "feat(widgets): add widget loading system"

git switch -q main

cd ..

printf "%b\n" "${GREEN}========================================${NC}"
printf "%b\n" "${GREEN}Setup complete!${NC}"
printf "%b\n" "${GREEN}========================================${NC}"
echo ""
echo "Repository state:"
echo "  • main: 2 commits (production code)"
echo "  • feature/user-dashboard: 5 commits (feature + bug fix)"
echo ""
printf "%b\n" "${YELLOW}Scenario:${NC}"
echo "  Production has a bug: session timeout too short (30 min)"
echo "  You already fixed it in your feature branch (60 min)"
echo "  Feature won't be ready for weeks, but fix is needed NOW"
echo ""
echo "Your task:"
echo "1. Switch to feature/user-dashboard and find bug fix commit"
echo "2. Note the SHA: ${BUGFIX_SHA:0:7}"
echo "3. Create hotfix branch from main: git switch -c hotfix/auth-timeout"
echo "4. Cherry-pick the fix: git cherry-pick ${BUGFIX_SHA:0:7}"
echo "5. Verify only the fix was copied (not dashboard features)"
echo ""
echo "When complete, run: ./verify.sh"
echo ""
