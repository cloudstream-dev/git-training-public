#!/usr/bin/env bash
set -euo pipefail

EXERCISE_DIR="exercise-work"
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

printf "%b\n" "${BLUE}========================================${NC}"
printf "%b\n" "${BLUE}Exercise 03: Basic Branching${NC}"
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
git init -q
git config user.name "Exercise User"
git config user.email "exercise@cloudstream.dev"

echo "Creating initial commits on main..."
cat > app.js << 'EOF'
// Main application file
function main() {
    console.log('CloudStream Application');
}
EOF

git add app.js
git commit -q -m "feat(app): add main application file"

cat > config.json << 'EOF'
{
    "version": "1.0.0",
    "environment": "production"
}
EOF

git add config.json
git commit -q -m "chore(config): add configuration file"

cd ..

printf "%b\n" "${GREEN}========================================${NC}"
printf "%b\n" "${GREEN}Setup complete!${NC}"
printf "%b\n" "${GREEN}========================================${NC}"
echo ""
echo "Repository created with 2 commits on main branch."
echo ""
echo "Your task:"
echo "1. Create a branch named 'feature/user-login'"
echo "2. Switch to that branch"
echo "3. Add login.js and auth.js files"
echo "4. Make 2 commits for these files"
echo "5. Verify main branch remains unchanged"
echo ""
echo "When complete, run: ./verify.sh"
echo ""
