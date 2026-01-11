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

echo "Verifying Exercise 14: Cherry Pick"
echo ""

if [ ! -d ".git" ]; then
    check "Repository initialized" "1"
    exit 1
fi
check "Repository initialized" "0"

# Check if hotfix branch exists
if git show-ref --verify --quiet refs/heads/hotfix/auth-timeout; then
    check "Hotfix branch exists" "0"
    HOTFIX_EXISTS=1
else
    check "Hotfix branch exists" "1"
    echo "  ${YELLOW}Create branch: git switch -c hotfix/auth-timeout${NC}"
    HOTFIX_EXISTS=0
fi

if [ "$HOTFIX_EXISTS" -eq 0 ]; then
    echo ""
    echo "Cannot verify without hotfix branch. Stopping."
    exit 1
fi

# Switch to hotfix branch
git checkout -q hotfix/auth-timeout 2>/dev/null

# Check if auth.js contains the fix (60 minutes)
if [ -f "auth.js" ]; then
    if grep -q "3600000" auth.js && grep -q "60 minutes" auth.js; then
        check "Bug fix was cherry-picked" "0"
        BUG_FIXED=1
    else
        check "Bug fix was cherry-picked" "1"
        echo "  ${YELLOW}Cherry-pick the auth timeout fix commit${NC}"
        BUG_FIXED=0
    fi
else
    check "Bug fix was cherry-picked" "1"
    echo "  ${YELLOW}auth.js missing${NC}"
    BUG_FIXED=0
fi

# Check that hotfix has minimal commits (should be 3: 2 from main + 1 cherry-pick)
HOTFIX_COMMIT_COUNT=$(git rev-list --count hotfix/auth-timeout)
if [ "$HOTFIX_COMMIT_COUNT" -le 4 ]; then
    check "Hotfix has minimal commits (not full feature)" "0"
else
    check "Hotfix has minimal commits (not full feature)" "1"
    echo "  ${YELLOW}Hotfix has $HOTFIX_COMMIT_COUNT commits - should only have the fix, not entire feature${NC}"
fi

# Check that dashboard.js and widgets.js do NOT exist in hotfix (feature code should not be there)
if [ ! -f "dashboard.js" ] && [ ! -f "widgets.js" ]; then
    check "Feature code not in hotfix (only the fix)" "0"
else
    check "Feature code not in hotfix (only the fix)" "1"
    echo "  ${YELLOW}Hotfix should not contain dashboard/widget feature code${NC}"
fi

# Switch to feature branch and verify it's unchanged
git checkout -q feature/user-dashboard 2>/dev/null
FEATURE_COMMIT_COUNT=$(git rev-list --count main..feature/user-dashboard)
if [ "$FEATURE_COMMIT_COUNT" -ge 4 ]; then
    check "Feature branch unchanged" "0"
else
    check "Feature branch unchanged" "1"
    echo "  ${YELLOW}Feature branch appears modified${NC}"
fi

# Verify branches are independent (hotfix is not merged into feature or vice versa)
git checkout -q hotfix/auth-timeout 2>/dev/null
if git log --oneline | grep -qi "dashboard" || git log --oneline | grep -qi "widget"; then
    check "Branches are independent" "1"
    echo "  ${YELLOW}Hotfix should not have dashboard/widget commits${NC}"
else
    check "Branches are independent" "0"
fi

echo ""
echo "========================================="
if [ "$CHECKS_PASSED" -eq "$CHECKS_TOTAL" ]; then
    printf "%b\n" "${GREEN}All checks passed! ($CHECKS_PASSED/$CHECKS_TOTAL)${NC}"
    echo "========================================="
    echo ""
    echo "Excellent! You've mastered:"
    echo "  • Cherry-picking specific commits"
    echo "  • Creating targeted hotfix branches"
    echo "  • Maintaining branch independence"
    echo "  • Selective commit copying"
    echo ""
    echo "Continue to: Exercise 15 - Complex Conflict"
    echo ""
    exit 0
else
    printf "%b\n" "${RED}Some checks failed. ($CHECKS_PASSED/$CHECKS_TOTAL passed)${NC}"
    echo "========================================="
    echo ""
    echo "Cherry-pick workflow:"
    echo "  1. Switch to feature/user-dashboard"
    echo "  2. Find the bug fix commit: git log --oneline"
    echo "  3. Note the SHA (look for 'increase session timeout')"
    echo "  4. Switch to main: git switch main"
    echo "  5. Create hotfix: git switch -c hotfix/auth-timeout"
    echo "  6. Cherry-pick: git cherry-pick <SHA>"
    echo ""
    exit 1
fi
