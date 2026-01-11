#!/usr/bin/env bash
set -euo pipefail

EXERCISE_DIR="exercise-work"
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

printf "%b\n" "${BLUE}========================================${NC}"
printf "%b\n" "${BLUE}Exercise 07: Resolving Merge Conflicts${NC}"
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
cat > config.json << 'EOF'
{
    "app": "CloudStream",
    "version": "1.0.0",
    "port": 3000,
    "debug": false
}
EOF

git add config.json
git commit -q -m "chore(config): add initial configuration"

echo "Creating feature branch with conflicting changes..."
git switch -q -c feature/update-config

cat > config.json << 'EOF'
{
    "app": "CloudStream",
    "version": "1.1.0",
    "port": 3000,
    "debug": true,
    "logging": "verbose"
}
EOF

git add config.json
git commit -q -m "feat(config): enable debug mode and verbose logging"

echo "Making conflicting changes on main..."
git switch -q main

cat > config.json << 'EOF'
{
    "app": "CloudStream",
    "version": "1.0.1",
    "port": 8080,
    "debug": false,
    "database": "postgresql"
}
EOF

git add config.json
git commit -q -m "feat(config): update port and add database config"

cd ..

printf "%b\n" "${GREEN}========================================${NC}"
printf "%b\n" "${GREEN}Setup complete!${NC}"
printf "%b\n" "${GREEN}========================================${NC}"
echo ""
echo "Repository state:"
echo "  • main branch: updated port to 8080, added database config"
echo "  • feature/update-config: bumped version, enabled debug, added logging"
echo "  • CONFLICT: Both branches modified config.json differently"
echo ""
echo "Your task:"
echo "1. Merge feature/update-config into main (will conflict)"
echo "2. Open config.json and examine conflict markers"
echo "3. Resolve by keeping best changes from both branches"
echo "4. Remove all conflict markers"
echo "5. Stage and complete the merge"
echo ""
echo "When complete, run: ./verify.sh"
echo ""
