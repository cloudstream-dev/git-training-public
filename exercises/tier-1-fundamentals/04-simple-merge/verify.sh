#!/usr/bin/env bash
set -uo pipefail

# Exercise 04: Simple Merge
# Verification script

# Source the common library
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../../../lib/common.sh
source "$SCRIPT_DIR/../../../lib/common.sh"

EXERCISE_DIR="exercise-work"

# Verify exercise directory exists
validate_exercise_dir "$EXERCISE_DIR" "setup.sh"

cd "$EXERCISE_DIR" || error_exit "Failed to enter exercise directory"

echo "Verifying Exercise 04: Simple Merge"
echo ""

if [ ! -d ".git" ]; then
    check "Repository initialized" "1"
    exit 1
fi
check "Repository initialized" "0"

MAIN_COMMITS=$(git rev-list --count main 2>/dev/null || echo "0")
if [ "$MAIN_COMMITS" -eq 4 ]; then
    check "Main branch has 4 commits" "0"
else
    check "Main branch has 4 commits" "1"
    printf "%b\n" "  ${YELLOW}Found: $MAIN_COMMITS commits. Expected: 4${NC}"
fi

if git log --oneline main | grep -q "Merge"; then
    check "No merge commit exists (fast-forward)" "1"
    printf "%b\n" "  ${YELLOW}Found a merge commit - should be fast-forward${NC}"
else
    check "No merge commit exists (fast-forward)" "0"
fi

if [ -f "profile.js" ] && [ -f "profile-update.js" ]; then
    check "Profile files exist on main" "0"
else
    check "Profile files exist on main" "1"
    printf "%b\n" "  ${YELLOW}Merge the feature branch to bring files to main${NC}"
fi

if git show-ref --verify --quiet refs/heads/feature/user-profile; then
    check "feature/user-profile branch deleted" "1"
    printf "%b\n" "  ${YELLOW}Delete the branch with: git branch -d feature/user-profile${NC}"
else
    check "feature/user-profile branch deleted" "0"
fi

BRANCH_COUNT=$(git branch | wc -l | tr -d ' ')
if [ "$BRANCH_COUNT" -eq 1 ]; then
    check "Only main branch remains" "0"
else
    check "Only main branch remains" "1"
    printf "%b\n" "  ${YELLOW}Found $BRANCH_COUNT branches${NC}"
fi

echo ""
echo "========================================="
if [ "$CHECKS_PASSED" -eq "$CHECKS_TOTAL" ]; then
    printf "%b\n" "${GREEN}All checks passed! ($CHECKS_PASSED/$CHECKS_TOTAL)${NC}"
    echo "========================================="
    echo ""
    echo "Excellent! You've mastered:"
    echo "  • Fast-forward merging"
    echo "  • Branch cleanup"
    echo "  • Linear history maintenance"
    echo ""
    echo "Next: Exercise 05 - Remote Basics"
    echo ""
    exit 0
else
    printf "%b\n" "${RED}Some checks failed. ($CHECKS_PASSED/$CHECKS_TOTAL passed)${NC}"
    echo "========================================="
    exit 1
fi
