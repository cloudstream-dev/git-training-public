#!/usr/bin/env bash
set -euo pipefail

EXERCISE_DIR="exercise-work"
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

printf "%b\n" "${BLUE}========================================${NC}"
printf "%b\n" "${BLUE}Exercise 12: Interactive Rebase${NC}"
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

echo "Creating initial commits on main..."
cat > app.js << 'EOF'
console.log('CloudStream App');
function main() {
    console.log('Starting application...');
}
main();
EOF

git add app.js
git commit -q -m "feat(app): initial application setup"

cat > utils.js << 'EOF'
function formatDate(date) {
    return date.toISOString();
}

module.exports = { formatDate };
EOF

git add utils.js
git commit -q -m "feat(utils): add date formatting utility"

echo "Creating feature branch with messy commits..."
git switch -q -c feature/dashboard

# Commit 1: Settings (will be out of order)
cat > settings.js << 'EOF'
const config = {
    theme: 'dark',
    language: 'en'
};

function getSettings() {
    return config;
}

module.exports = { getSettings };
EOF

git add settings.js
git commit -q -m "feat(settings): add user settings"

# Commit 2: Dashboard part 1
cat > dashboard.js << 'EOF'
function renderDashboard() {
    console.log('Rendering dashboard...');
}

module.exports = { renderDashboard };
EOF

git add dashboard.js
git commit -q -m "feat(dashboard): add dashboard rendering"

# Commit 3: WIP commit (should be squashed)
cat >> dashboard.js << 'EOF'

function updateDashboard(data) {
    console.log('Updating dashboard with:', data);
}

module.exports = { renderDashboard, updateDashboard };
EOF

git add dashboard.js
git commit -q -m "WIP"

# Commit 4: Fix typo (should be squashed)
sed 's/Rendering dashboard/Loading dashboard/' dashboard.js > dashboard.js.tmp && mv dashboard.js.tmp dashboard.js
git add dashboard.js
git commit -q -m "fix typo"

# Commit 5: Config (should come before settings)
cat > config.js << 'EOF'
const defaultConfig = {
    apiUrl: 'https://api.cloudstream.dev',
    timeout: 5000
};

module.exports = { defaultConfig };
EOF

git add config.js
git commit -q -m "feat(config): add configuration module"

# Commit 6: Another WIP (should be squashed with settings)
cat >> settings.js << 'EOF'

function updateSettings(newSettings) {
    Object.assign(config, newSettings);
}

module.exports = { getSettings, updateSettings };
EOF

git add settings.js
git commit -q -m "WIP add update function"

git switch -q main

cd ..

printf "%b\n" "${GREEN}========================================${NC}"
printf "%b\n" "${GREEN}Setup complete!${NC}"
printf "%b\n" "${GREEN}========================================${NC}"
echo ""
echo "Repository state:"
echo "  • main: 2 commits (clean)"
echo "  • feature/dashboard: 6 messy commits on feature branch"
echo ""
echo "Messy commits to clean up:"
echo "  1. Config and settings are out of order"
echo "  2. Two 'WIP' commits need squashing"
echo "  3. 'fix typo' commit needs squashing"
echo "  4. Commit messages need improvement"
echo ""
echo "Your task:"
echo "1. Switch to feature/dashboard"
echo "2. Run: git rebase -i main"
echo "3. Squash WIP and fix commits into their features"
echo "4. Reorder config before settings"
echo "5. Clean up commit messages"
echo ""
echo "Goal: Reduce 6 messy commits to ~3 clean, logical commits"
echo ""
echo "When complete, run: ./verify.sh"
echo ""
