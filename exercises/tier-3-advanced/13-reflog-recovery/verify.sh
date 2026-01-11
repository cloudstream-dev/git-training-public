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

echo "Verifying Exercise 13: Reflog Recovery"
echo ""

if [ ! -d ".git" ]; then
    check "Repository initialized" "1"
    exit 1
fi
check "Repository initialized" "0"

# Check if we're on the feature branch
CURRENT_BRANCH=$(git branch --show-current)
if [ "$CURRENT_BRANCH" = "feature/analytics" ] || [ "$CURRENT_BRANCH" = "recovery" ]; then
    BRANCH_NAME=$CURRENT_BRANCH
else
    # Check if recovery branch exists
    if git show-ref --verify --quiet refs/heads/recovery; then
        BRANCH_NAME="recovery"
        git checkout -q recovery 2>/dev/null
    else
        BRANCH_NAME="feature/analytics"
        git checkout -q feature/analytics 2>/dev/null
    fi
fi

# Check if commits were recovered (should have more than 2 commits)
COMMIT_COUNT=$(git rev-list --count HEAD)
if [ "$COMMIT_COUNT" -gt 2 ]; then
    check "Lost commits were recovered" "0"
else
    check "Lost commits were recovered" "1"
    echo "  ${YELLOW}Only $COMMIT_COUNT commits found. Use reflog to recover.${NC}"
fi

# Check if feature files exist
if [ -f "analytics.js" ] && [ -f "dashboard.js" ]; then
    check "All feature files exist" "0"
else
    check "All feature files exist" "1"
    echo "  ${YELLOW}analytics.js or dashboard.js missing${NC}"
fi

# Check if recovery branch was created (optional but recommended)
if git show-ref --verify --quiet refs/heads/recovery; then
    check "Recovery branch created" "0"
    RECOVERY_BRANCH_EXISTS=1
else
    # This is optional, so we'll pass but note it
    check "Recovery branch created (optional)" "0"
    RECOVERY_BRANCH_EXISTS=0
fi

# Check if analytics.js has the user action tracking function
if [ -f "analytics.js" ]; then
    if grep -q "trackUserAction" analytics.js; then
        check "Feature work is intact (all functions present)" "0"
    else
        check "Feature work is intact (all functions present)" "1"
        echo "  ${YELLOW}trackUserAction function missing - may not have recovered all commits${NC}"
    fi
else
    check "Feature work is intact (all functions present)" "1"
fi

# Check reflog exists and was used
REFLOG_ENTRIES=$(git reflog | wc -l)
if [ "$REFLOG_ENTRIES" -gt 5 ]; then
    check "Reflog contains operation history" "0"
else
    check "Reflog contains operation history" "1"
    echo "  ${YELLOW}Reflog seems incomplete${NC}"
fi

echo ""
echo "========================================="
if [ "$CHECKS_PASSED" -eq "$CHECKS_TOTAL" ]; then
    printf "%b\n" "${GREEN}All checks passed! ($CHECKS_PASSED/$CHECKS_TOTAL)${NC}"
    echo "========================================="
    echo ""
    echo "Outstanding! You've mastered:"
    echo "  • Using reflog to find lost commits"
    echo "  • Recovering from destructive operations"
    echo "  • Creating recovery branches safely"
    echo "  • Understanding Git's safety mechanisms"
    echo ""
    echo "You now have the confidence to experiment!"
    echo ""
    echo "Continue to: Exercise 14 - Cherry Pick"
    echo ""
    exit 0
else
    printf "%b\n" "${RED}Some checks failed. ($CHECKS_PASSED/$CHECKS_TOTAL passed)${NC}"
    echo "========================================="
    echo ""
    echo "Recovery steps:"
    echo "  1. Run: git reflog"
    echo "  2. Find the commit before the reset (look for 'user action tracking')"
    echo "  3. Note the SHA (7-character hash)"
    echo "  4. Run: git reset --hard <SHA>"
    echo "  OR safer: git branch recovery <SHA> && git switch recovery"
    echo ""
    exit 1
fi
