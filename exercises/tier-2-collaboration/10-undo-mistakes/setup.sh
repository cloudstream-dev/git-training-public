#!/usr/bin/env bash
set -euo pipefail

EXERCISE_DIR="exercise-work"
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

printf "%b\n" "${BLUE}========================================${NC}"
printf "%b\n" "${BLUE}Exercise 10: Undo Mistakes${NC}"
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
cat > app.js << 'EOF'
console.log('CloudStream App');
EOF

git add app.js
git commit -q -m "feat(app): add main application"

cat > utils.js << 'EOF'
function formatDate(date) {
    return date.toISOString();
}
EOF

git add utils.js
git commit -q -m "feat(utils): add date utilities"

echo "Creating commit with typo in message..."
cat > auth.js << 'EOF'
function login(user, pass) {
    return authenticate(user, pass);
}
EOF

git add auth.js
git commit -q -m "feat(auth): add autentication"  # Typo: "autentication"

echo "Creating commit to be reverted later..."
cat > temp-feature.js << 'EOF'
// This feature turned out to be a bad idea
function temporaryFeature() {
    console.log('This should be removed');
}
EOF

git add temp-feature.js
git commit -q -m "feat(temp): add temporary feature"

echo "Creating staged files (will practice unstaging)..."
cat > staged-file.txt << 'EOF'
This file was accidentally staged
EOF

git add staged-file.txt

cd ..

printf "%b\n" "${GREEN}========================================${NC}"
printf "%b\n" "${GREEN}Setup complete!${NC}"
printf "%b\n" "${GREEN}========================================${NC}"
echo ""
echo "Repository state with mistakes:"
echo "  • Typo in commit message: 'autentication' should be 'authentication'"
echo "  • staged-file.txt is staged (shouldn't be)"
echo "  • temp-feature.js commit needs to be reverted"
echo ""
echo "Your task:"
echo "1. Amend the commit message to fix typo"
echo "2. Unstage staged-file.txt"
echo "3. Practice reset --soft (uncommit but keep changes)"
echo "4. Practice reset --hard (discard changes)"
echo "5. Revert the temp-feature commit"
echo ""
echo "When complete, run: ./verify.sh"
echo ""
