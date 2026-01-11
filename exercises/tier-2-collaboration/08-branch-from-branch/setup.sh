#!/usr/bin/env bash
set -euo pipefail

EXERCISE_DIR="exercise-work"
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

printf "%b\n" "${BLUE}========================================${NC}"
printf "%b\n" "${BLUE}Exercise 08: Branch from Branch${NC}"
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

echo "Creating initial state on main..."
cat > app.js << 'EOF'
console.log('CloudStream Application');
function init() {
    console.log('App starting...');
}
EOF

git add app.js
git commit -q -m "feat(app): add main application file"

echo "Creating authentication feature branch..."
git switch -q -c feature/authentication

cat > auth.js << 'EOF'
function login(username, password) {
    // Authentication logic
    return authenticateUser(username, password);
}

function logout() {
    clearSession();
}
EOF

git add auth.js
git commit -q -m "feat(auth): add login and logout functions"

cat > session.js << 'EOF'
function createSession(userId) {
    // Session management
    return { userId, token: generateToken() };
}

function clearSession() {
    // Clear user session
}
EOF

git add session.js
git commit -q -m "feat(auth): add session management"

git switch -q main
cd ..

printf "%b\n" "${GREEN}========================================${NC}"
printf "%b\n" "${GREEN}Setup complete!${NC}"
printf "%b\n" "${GREEN}========================================${NC}"
echo ""
echo "Repository state:"
echo "  • main branch: has basic app.js"
echo "  • feature/authentication: has auth.js and session.js (not merged)"
echo ""
echo "Your task:"
echo "1. Create feature/user-dashboard FROM feature/authentication"
echo "2. Add dashboard.js and dashboard.css on new branch"
echo "3. Make 2 commits for these files"
echo "4. Verify proper branch hierarchy"
echo ""
echo "When complete, run: ./verify.sh"
echo ""
