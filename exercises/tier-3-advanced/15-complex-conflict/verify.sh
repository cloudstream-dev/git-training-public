#!/usr/bin/env bash
set -uo pipefail

EXERCISE_DIR="exercise-work"
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

CHECKS_PASSED=0
CHECKS_TOTAL=0

check() {
    CHECKS_TOTAL=$((CHECKS_TOTAL + 1))
    if [ "$2" = "0" ]; then
        printf "%b\n" "${GREEN}✓${NC} $1"
        CHECKS_PASSED=$((CHECKS_PASSED + 1))
    else
        printf "%b\n" "${RED}✗${NC} $1"
    fi
}

if [ ! -d "$EXERCISE_DIR" ]; then
    printf "%b\n" "${RED}Error: Exercise directory not found.${NC}"
    echo "Run ./setup.sh first"
    exit 1
fi

cd "$EXERCISE_DIR"

echo "Verifying Exercise 15: Complex Conflict Resolution"
echo ""

if [ ! -d ".git" ]; then
    check "Repository initialized" "1"
    exit 1
fi
check "Repository initialized" "0"

# Check if merge was completed
if git log --oneline | grep -qi "merge"; then
    check "Merge was completed" "0"
    MERGE_DONE=1
else
    check "Merge was completed" "1"
    echo "  ${YELLOW}No merge commit found. Complete the merge.${NC}"
    MERGE_DONE=0
fi

# Check no conflict markers remain in any file
CONFLICT_MARKERS=0
for file in api.js config.js service.js app.js; do
    if [ -f "$file" ]; then
        if grep -q "<<<<<<< " "$file" || grep -q "=======" "$file" || grep -q ">>>>>>> " "$file"; then
            CONFLICT_MARKERS=1
        fi
    fi
done

if [ "$CONFLICT_MARKERS" -eq 0 ]; then
    check "No conflict markers remain" "0"
else
    check "No conflict markers remain" "1"
    echo "  ${YELLOW}Found conflict markers in files. Complete resolution.${NC}"
fi

# Check that async/await pattern is present (Team A's refactoring)
if [ -f "api.js" ]; then
    if grep -q "async function" api.js && grep -q "await" api.js; then
        check "API refactoring preserved (async/await)" "0"
    else
        check "API refactoring preserved (async/await)" "1"
        echo "  ${YELLOW}async/await pattern should be preserved from Team A${NC}"
    fi
else
    check "API refactoring preserved (async/await)" "1"
fi

# Check that Team B's features are preserved
TEAM_B_FEATURES=0

if [ -f "api.js" ]; then
    if grep -q "cache" api.js || grep -q "clearCache" api.js; then
        TEAM_B_FEATURES=$((TEAM_B_FEATURES + 1))
    fi
fi

if [ -f "config.js" ]; then
    if grep -q "environment" config.js || grep -q "getEnvironment" config.js; then
        TEAM_B_FEATURES=$((TEAM_B_FEATURES + 1))
    fi
fi

if [ -f "service.js" ]; then
    if grep -q "batch" service.js || grep -q "batchGetUsers" service.js; then
        TEAM_B_FEATURES=$((TEAM_B_FEATURES + 1))
    fi
fi

if [ -f "app.js" ]; then
    if grep -q "loadMultipleUsers" app.js; then
        TEAM_B_FEATURES=$((TEAM_B_FEATURES + 1))
    fi
fi

if [ "$TEAM_B_FEATURES" -ge 3 ]; then
    check "Team B features preserved (caching, env, batch)" "0"
else
    check "Team B features preserved (caching, env, batch)" "1"
    echo "  ${YELLOW}Missing Team B features (found $TEAM_B_FEATURES/4). Preserve both teams' work.${NC}"
fi

# Check that all modules use async/await consistently
ASYNC_CONSISTENCY=1
for file in config.js service.js app.js; do
    if [ -f "$file" ]; then
        # Check if file uses async keyword where appropriate
        if ! grep -q "async" "$file"; then
            ASYNC_CONSISTENCY=0
        fi
    fi
done

if [ "$ASYNC_CONSISTENCY" -eq 1 ]; then
    check "Code structure is consistent (all modules async)" "0"
else
    check "Code structure is consistent (all modules async)" "1"
    echo "  ${YELLOW}All modules should use async/await pattern${NC}"
fi

# Check that all required files exist
if [ -f "api.js" ] && [ -f "config.js" ] && [ -f "service.js" ] && [ -f "app.js" ]; then
    check "All files present and intact" "0"
else
    check "All files present and intact" "1"
    echo "  ${YELLOW}Some files are missing${NC}"
fi

echo ""
echo "========================================="
if [ "$CHECKS_PASSED" -eq "$CHECKS_TOTAL" ]; then
    printf "%b\n" "${GREEN}All checks passed! ($CHECKS_PASSED/$CHECKS_TOTAL)${NC}"
    echo "========================================="
    echo ""
    echo "🎉 CONGRATULATIONS! 🎉"
    echo ""
    echo "You've completed ALL 15 exercises!"
    echo ""
    echo "You've mastered:"
    echo "  • Complex conflict resolution"
    echo "  • Systematic merge strategies"
    echo "  • Preserving work from multiple teams"
    echo "  • Professional-level Git workflows"
    echo ""
    echo "✅ Tier 1: Fundamentals - Complete"
    echo "✅ Tier 2: Collaboration - Complete"
    echo "✅ Tier 3: Advanced - Complete"
    echo ""
    echo "You now have professional Git skills!"
    echo ""
    echo "Next steps:"
    echo "  • Practice these skills in real projects"
    echo "  • Share your knowledge with teammates"
    echo "  • Continue learning advanced Git topics"
    echo ""
    echo "Welcome to the 1% of Git users! 🚀"
    echo ""
    exit 0
else
    printf "%b\n" "${RED}Some checks failed. ($CHECKS_PASSED/$CHECKS_TOTAL passed)${NC}"
    echo "========================================="
    echo ""
    echo "Resolution strategy:"
    echo "  1. Start merge: git merge team-b/new-features"
    echo "  2. Resolve api.js first (foundation):"
    echo "     - Keep async/await structure"
    echo "     - Add caching functionality"
    echo "  3. Resolve config.js:"
    echo "     - Keep async loadConfig"
    echo "     - Add environment and getEnvironment"
    echo "  4. Resolve service.js:"
    echo "     - Keep async functions"
    echo "     - Add batchGetUsers function"
    echo "  5. Resolve app.js:"
    echo "     - Keep async init and loadUser"
    echo "     - Add loadMultipleUsers"
    echo "  6. Stage all: git add ."
    echo "  7. Complete: git commit"
    echo ""
    exit 1
fi
