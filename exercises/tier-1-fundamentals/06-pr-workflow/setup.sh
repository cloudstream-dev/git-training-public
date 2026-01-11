#!/usr/bin/env bash
set -euo pipefail

EXERCISE_DIR="exercise-work"
REMOTE_DIR="remote.git"
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

printf "%b\n" "${BLUE}========================================${NC}"
printf "%b\n" "${BLUE}Exercise 06: Pull Request Workflow${NC}"
printf "%b\n" "${BLUE}========================================${NC}"
echo ""

# Clean previous attempts
if [ -d "$EXERCISE_DIR" ]; then
    printf "%b\n" "${YELLOW}Cleaning previous exercise attempt...${NC}"
    rm -rf "$EXERCISE_DIR"
fi
if [ -d "$REMOTE_DIR" ]; then
    rm -rf "$REMOTE_DIR"
fi
echo ""

echo "Creating bare remote repository..."
git init --bare -q "$REMOTE_DIR"
echo ""

echo "Creating local repository..."
mkdir -p "$EXERCISE_DIR"
cd "$EXERCISE_DIR"

git init -q -b main
git config user.name "Exercise User"
git config user.email "exercise@cloudstream.dev"
git remote add origin ../remote.git

echo "Creating initial commits on main..."
echo "# CloudStream Dashboard" > README.md
git add README.md
git commit -q -m "docs(readme): add project readme"

cat > app.js << 'EOF'
console.log('CloudStream Dashboard');
function initialize() {
    console.log('App initialized');
}
EOF
git add app.js
git commit -q -m "feat(app): add main application"

git push -q -u origin main

echo "Creating feature branch with user dashboard work..."
git switch -q -c feature/user-dashboard

cat > dashboard.js << 'EOF'
function renderDashboard(user) {
    return `
        <div class="dashboard">
            <h1>Welcome, ${user.name}</h1>
            <div class="stats"><!-- stats here --></div>
        </div>
    `;
}
EOF
git add dashboard.js
git commit -q -m "feat(dashboard): add dashboard rendering function"

cat > dashboard.css << 'EOF'
.dashboard {
    padding: 20px;
    background: #f5f5f5;
}
.dashboard h1 {
    color: #333;
}
EOF
git add dashboard.css
git commit -q -m "style(dashboard): add dashboard styles"

cat >> README.md << 'EOF'

## Features
- User dashboard with personalized greeting
- Statistics display
EOF
git add README.md
git commit -q -m "docs(readme): document dashboard features"

cd ..

printf "%b\n" "${GREEN}========================================${NC}"
printf "%b\n" "${GREEN}Setup complete!${NC}"
printf "%b\n" "${GREEN}========================================${NC}"
echo ""
echo "Repository state:"
echo "  • main branch: pushed to remote"
echo "  • feature/user-dashboard branch: ready for PR"
echo "  • 3 commits on feature branch (dashboard functionality)"
echo ""
echo "Your task:"
echo "1. Push feature/user-dashboard branch to origin"
echo "2. Create PR-DESCRIPTION.md with all required sections"
echo "3. Ensure everything follows CloudStream conventions"
echo "4. Verify readiness for PR submission"
echo ""
echo "When complete, run: ./verify.sh"
echo ""
