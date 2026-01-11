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
    local description="$1"
    local result="$2"
    CHECKS_TOTAL=$((CHECKS_TOTAL + 1))

    if [ "$result" = "0" ]; then
        echo -e "${GREEN}✓${NC} $description"
        CHECKS_PASSED=$((CHECKS_PASSED + 1))
    else
        echo -e "${RED}✗${NC} $description"
    fi
}

if [ ! -d "$EXERCISE_DIR" ]; then
    echo -e "${RED}Error: Exercise directory not found.${NC}"
    echo "Run './setup.sh' first."
    exit 1
fi

cd "$EXERCISE_DIR"

echo "Verifying Exercise 03: Basic Branching"
echo ""

# Check 1: Git repository initialized
if [ -d ".git" ]; then
    check "Repository initialized" "0"
else
    check "Repository initialized" "1"
    exit 1
fi

# Check 2: Branch feature/user-login exists
if git show-ref --verify --quiet refs/heads/feature/user-login; then
    check "Branch 'feature/user-login' exists" "0"
    FEATURE_EXISTS=1
else
    check "Branch 'feature/user-login' exists" "1"
    echo "  ${YELLOW}Hint: Create with 'git branch feature/user-login' or 'git switch -c feature/user-login'${NC}"
    FEATURE_EXISTS=0
fi

# Check 3: Branch name follows conventions
if [ "$FEATURE_EXISTS" -eq 1 ]; then
    if git branch | grep -q "feature/user-login"; then
        check "Branch name follows conventions" "0"
    else
        check "Branch name follows conventions" "1"
    fi
else
    check "Branch name follows conventions" "1"
fi

# Check 4: Feature branch has 2 new commits (4 total)
if [ "$FEATURE_EXISTS" -eq 1 ]; then
    FEATURE_COMMITS=$(git rev-list --count feature/user-login)
    if [ "$FEATURE_COMMITS" -eq 4 ]; then
        check "Feature branch has 2 new commits (4 total)" "0"
    else
        check "Feature branch has 2 new commits" "1"
        echo "  ${YELLOW}Found: $FEATURE_COMMITS commits${NC}"
        echo "  ${YELLOW}Expected: 4 (2 from setup + 2 new)${NC}"
    fi
else
    check "Feature branch has 2 new commits" "1"
fi

# Check 5: login.js exists on feature branch
if [ "$FEATURE_EXISTS" -eq 1 ]; then
    git checkout -q feature/user-login 2>/dev/null || true
    if [ -f "login.js" ] && [ -s "login.js" ]; then
        check "login.js exists on feature branch" "0"
    else
        check "login.js exists on feature branch" "1"
        echo "  ${YELLOW}Create login.js on the feature/user-login branch${NC}"
    fi
else
    check "login.js exists on feature branch" "1"
fi

# Check 6: auth.js exists on feature branch
if [ "$FEATURE_EXISTS" -eq 1 ]; then
    if [ -f "auth.js" ] && [ -s "auth.js" ]; then
        check "auth.js exists on feature branch" "0"
    else
        check "auth.js exists on feature branch" "1"
        echo "  ${YELLOW}Create auth.js on the feature/user-login branch${NC}"
    fi
else
    check "auth.js exists on feature branch" "1"
fi

# Check 7: Main branch unchanged (still 2 commits)
MAIN_COMMITS=$(git rev-list --count main)
if [ "$MAIN_COMMITS" -eq 2 ]; then
    check "Main branch unchanged (2 commits)" "0"
else
    check "Main branch unchanged (2 commits)" "1"
    echo "  ${YELLOW}Main should still have exactly 2 commits${NC}"
    echo "  ${YELLOW}Found: $MAIN_COMMITS commits${NC}"
fi

# Check 8: Currently on feature branch
CURRENT_BRANCH=$(git rev-parse --abbrev-ref HEAD)
if [ "$CURRENT_BRANCH" = "feature/user-login" ]; then
    check "Currently on feature branch" "0"
else
    check "Currently on feature branch" "1"
    echo "  ${YELLOW}You should end on feature/user-login branch${NC}"
    echo "  ${YELLOW}Current branch: $CURRENT_BRANCH${NC}"
fi

echo ""
echo "========================================="
if [ "$CHECKS_PASSED" -eq "$CHECKS_TOTAL" ]; then
    echo -e "${GREEN}All checks passed! ($CHECKS_PASSED/$CHECKS_TOTAL)${NC}"
    echo "========================================="
    echo ""
    echo "Excellent! You've mastered:"
    echo "  • Creating feature branches"
    echo "  • Following naming conventions"
    echo "  • Switching between branches"
    echo "  • Keeping work isolated"
    echo ""
    echo "Next: Exercise 04 - Simple Merge"
    echo ""
    exit 0
else
    echo -e "${RED}Some checks failed. ($CHECKS_PASSED/$CHECKS_TOTAL passed)${NC}"
    echo "========================================="
    echo ""
    exit 1
fi
