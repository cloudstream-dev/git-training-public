#!/usr/bin/env bash
set -uo pipefail

# Exercise 09: Stash Basics
# Verification script

# Source the common library
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../../../lib/common.sh
source "$SCRIPT_DIR/../../../lib/common.sh"

EXERCISE_DIR="exercise-work"

# Verify exercise directory exists
validate_exercise_dir "$EXERCISE_DIR" "setup.sh"

cd "$EXERCISE_DIR" || error_exit "Failed to enter exercise directory"

echo "Verifying Exercise 09: Stash Basics"
echo ""

if [ ! -d ".git" ]; then
    check "Repository initialized" "1"
    exit 1
fi
check "Repository initialized" "0"

if git show-ref --verify --quiet refs/heads/bugfix/urgent-fix; then
    git checkout -q bugfix/urgent-fix 2>/dev/null
    BUGFIX_COMMITS=$(git rev-list --count bugfix/urgent-fix)
    MAIN_COMMITS=$(git rev-list --count main)

    if [ "$BUGFIX_COMMITS" -gt "$MAIN_COMMITS" ]; then
        check "Bugfix branch exists with commit" "0"
    else
        check "Bugfix branch exists with commit" "1"
        printf "%b\n" "  ${YELLOW}Make a commit on bugfix/urgent-fix branch${NC}"
    fi
else
    check "Bugfix branch exists with commit" "1"
    printf "%b\n" "  ${YELLOW}Create bugfix/urgent-fix and make a commit${NC}"
fi

git checkout -q main 2>/dev/null
if [ -f "feature.js" ] && git log --all --oneline | grep -qi "feature"; then
    check "Feature work completed and committed" "0"
else
    check "Feature work completed and committed" "1"
    printf "%b\n" "  ${YELLOW}Apply stash and commit the feature work${NC}"
fi

if [ -z "$(git status --porcelain)" ]; then
    check "No uncommitted changes remain" "0"
else
    check "No uncommitted changes remain" "1"
    printf "%b\n" "  ${YELLOW}Commit or stash all remaining changes${NC}"
fi

STASH_COUNT=$(git stash list | wc -l)
if [ "$STASH_COUNT" -eq 0 ]; then
    check "No stashes in stash list" "0"
else
    check "No stashes in stash list" "1"
    printf "%b\n" "  ${YELLOW}Apply or drop all stashes (use 'git stash pop')${NC}"
fi

echo ""
echo "========================================="
if [ "$CHECKS_PASSED" -eq "$CHECKS_TOTAL" ]; then
    printf "%b\n" "${GREEN}All checks passed! ($CHECKS_PASSED/$CHECKS_TOTAL)${NC}"
    echo "========================================="
    echo ""
    echo "Excellent! You've mastered:"
    echo "  • Stashing uncommitted changes"
    echo "  • Context switching without losing work"
    echo "  • Applying stashes to continue work"
    echo ""
    echo "Next: Exercise 10 - Undo Mistakes"
    echo ""
    exit 0
else
    printf "%b\n" "${RED}Some checks failed. ($CHECKS_PASSED/$CHECKS_TOTAL passed)${NC}"
    echo "========================================="
    exit 1
fi
