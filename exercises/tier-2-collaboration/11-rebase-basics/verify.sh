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
    exit 1
fi

cd "$EXERCISE_DIR"

echo "Verifying Exercise 11: Rebase Basics"
echo ""

if [ ! -d ".git" ]; then
    check "Repository initialized" "1"
    exit 1
fi
check "Repository initialized" "0"

if git show-ref --verify --quiet refs/heads/feature/user-profile; then
    check "Feature branch exists" "0"
    FEATURE_EXISTS=1
else
    check "Feature branch exists" "1"
    printf "%b\n" "  ${YELLOW}Feature branch missing${NC}"
    FEATURE_EXISTS=0
fi

# Check if rebase was performed by verifying feature contains main's commits
if [ "$FEATURE_EXISTS" -eq 1 ]; then
    git checkout -q feature/user-profile 2>/dev/null

    # Feature should have config.json (from main)
    if [ -f "config.json" ]; then
        check "Rebase was performed (feature based on latest main)" "0"
    else
        check "Rebase was performed (feature based on latest main)" "1"
        printf "%b\n" "  ${YELLOW}Run 'git rebase main' while on feature branch${NC}"
    fi
else
    check "Rebase was performed (feature based on latest main)" "1"
fi

# Check no merge commits exist
if git log --oneline feature/user-profile | grep -qi "merge"; then
    check "No merge commits exist" "1"
    printf "%b\n" "  ${YELLOW}Rebase should not create merge commits${NC}"
else
    check "No merge commits exist" "0"
fi

# Check history is linear (feature commits come after all main commits)
if [ "$FEATURE_EXISTS" -eq 1 ]; then
    # Check if profile commits are at the top
    TOP_COMMIT=$(git log --oneline -1 --grep="profile" || echo "")
    if [ -n "$TOP_COMMIT" ]; then
        check "History is linear" "0"
    else
        check "History is linear" "1"
        printf "%b\n" "  ${YELLOW}After rebase, feature commits should be on top${NC}"
    fi
else
    check "History is linear" "1"
fi

echo ""
echo "========================================="
if [ "$CHECKS_PASSED" -eq "$CHECKS_TOTAL" ]; then
    printf "%b\n" "${GREEN}All checks passed! ($CHECKS_PASSED/$CHECKS_TOTAL)${NC}"
    echo "========================================="
    echo ""
    echo "Outstanding! You've mastered:"
    echo "  • Rebasing feature branches"
    echo "  • Maintaining linear history"
    echo "  • Understanding rebase vs merge"
    echo ""
    echo "🎉 TIER 2 COMPLETE! 🎉"
    echo ""
    echo "You've mastered Git collaboration workflows!"
    echo "Ready for advanced techniques?"
    echo ""
    echo "Continue to: Tier 3 - Advanced"
    echo ""
    exit 0
else
    printf "%b\n" "${RED}Some checks failed. ($CHECKS_PASSED/$CHECKS_TOTAL passed)${NC}"
    echo "========================================="
    exit 1
fi
