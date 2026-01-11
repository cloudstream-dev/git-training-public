#!/usr/bin/env bash
set -euo pipefail

EXERCISE_DIR="exercise-work"
REMOTE_DIR="remote.git"
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

printf "%b\n" "${BLUE}========================================${NC}"
printf "%b\n" "${BLUE}Exercise 05: Remote Basics${NC}"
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

echo "Creating bare remote repository (simulates GitHub)..."
git init --bare -q "$REMOTE_DIR"
echo "Remote repository created at: $REMOTE_DIR"
echo ""

echo "Creating local repository..."
mkdir -p "$EXERCISE_DIR"
cd "$EXERCISE_DIR"

git init -q -b main
git config user.name "Exercise User"
git config user.email "exercise@cloudstream.dev"

echo "Creating initial commits..."
echo "# CloudStream Project" > README.md
git add README.md
git commit -q -m "docs(readme): initial project documentation"

cat > app.js << 'EOF'
console.log('CloudStream App');
function init() {
    console.log('Initializing...');
}
EOF
git add app.js
git commit -q -m "feat(app): add main application"

cd ..

printf "%b\n" "${GREEN}========================================${NC}"
printf "%b\n" "${GREEN}Setup complete!${NC}"
printf "%b\n" "${GREEN}========================================${NC}"
echo ""
echo "Repository state:"
echo "  • Local repository: exercise-work/"
echo "  • Remote repository: remote.git/ (simulates GitHub)"
echo "  • No remote configured yet"
echo ""
echo "Your task:"
echo "1. Add remote named 'origin' pointing to ../remote.git"
echo "2. Push main branch with -u flag"
echo "3. Create feature/api-integration branch"
echo "4. Make a commit on feature branch"
echo "5. Push feature branch with -u flag"
echo ""
echo "When complete, run: ./verify.sh"
echo ""
