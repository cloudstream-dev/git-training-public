#!/usr/bin/env bash
set -euo pipefail

EXERCISE_DIR="exercise-work"
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

printf "%b\n" "${BLUE}========================================${NC}"
printf "%b\n" "${BLUE}Exercise 11: Rebase Basics${NC}"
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
console.log('CloudStream App v1.0');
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
git commit -q -m "feat(utils): add utilities"

echo "Creating feature branch..."
git switch -q -c feature/user-profile

cat > profile.js << 'EOF'
function getUserProfile(id) {
    return { id, name: 'User' };
}
EOF

git add profile.js
git commit -q -m "feat(profile): add profile functionality"

cat > profile.css << 'EOF'
.profile {
    padding: 20px;
}
EOF

git add profile.css
git commit -q -m "style(profile): add profile styles"

echo "Adding more commits to main (creating divergence)..."
git switch -q main

cat > config.json << 'EOF'
{
    "version": "1.1.0",
    "environment": "production"
}
EOF

git add config.json
git commit -q -m "chore(config): add configuration file"

cat >> utils.js << 'EOF'

function formatCurrency(amount) {
    return '$' + amount.toFixed(2);
}
EOF

git add utils.js
git commit -q -m "feat(utils): add currency formatting"

cd ..

printf "%b\n" "${GREEN}========================================${NC}"
printf "%b\n" "${GREEN}Setup complete!${NC}"
printf "%b\n" "${GREEN}========================================${NC}"
echo ""
echo "Repository state (diverged):"
echo "  • main: 4 commits (added config, updated utils)"
echo "  • feature/user-profile: 4 commits (2 shared + 2 profile)"
echo "  • Branches have diverged!"
echo ""
echo "Your task:"
echo "1. Switch to feature/user-profile branch"
echo "2. Rebase onto main: git rebase main"
echo "3. Resolve any conflicts if they occur"
echo "4. Verify linear history (no merge commits)"
echo ""
echo "When complete, run: ./verify.sh"
echo ""
