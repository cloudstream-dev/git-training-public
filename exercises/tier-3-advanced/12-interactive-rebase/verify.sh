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

echo "Verifying Exercise 12: Interactive Rebase"
echo ""

if [ ! -d ".git" ]; then
    check "Repository initialized" "1"
    exit 1
fi
check "Repository initialized" "0"

if git show-ref --verify --quiet refs/heads/feature/dashboard; then
    check "Feature branch exists" "0"
    FEATURE_EXISTS=1
else
    check "Feature branch exists" "1"
    echo "  ${YELLOW}Feature branch not found${NC}"
    FEATURE_EXISTS=0
    exit 1
fi

git checkout -q feature/dashboard 2>/dev/null

# Check that commits were squashed (should have fewer than 6 commits)
COMMIT_COUNT=$(git rev-list --count main..feature/dashboard)
if [ "$COMMIT_COUNT" -lt 6 ]; then
    check "Commits were squashed (fewer commits than original)" "0"
else
    check "Commits were squashed (fewer commits than original)" "1"
    echo "  ${YELLOW}Expected fewer than 6 commits, found $COMMIT_COUNT${NC}"
fi

# Check no WIP commits remain
if git log --oneline main..feature/dashboard | grep -qi "WIP"; then
    check "No WIP or temporary commits remain" "1"
    echo "  ${YELLOW}Found WIP commits in history${NC}"
else
    check "No WIP or temporary commits remain" "0"
fi

# Check that all files still exist (rebase didn't lose changes)
if [ -f "dashboard.js" ] && [ -f "settings.js" ] && [ -f "config.js" ]; then
    check "Feature code is intact" "0"
else
    check "Feature code is intact" "1"
    echo "  ${YELLOW}Some files are missing${NC}"
fi

# Check that config comes before settings in history (logical order)
CONFIG_COMMIT=$(git log --oneline --all --grep="config" | head -1 | awk '{print $1}')
SETTINGS_COMMIT=$(git log --oneline --all --grep="settings" | head -1 | awk '{print $1}')

if [ -n "$CONFIG_COMMIT" ] && [ -n "$SETTINGS_COMMIT" ]; then
    # Check if config is an ancestor of settings (comes before)
    if git merge-base --is-ancestor "$CONFIG_COMMIT" "$SETTINGS_COMMIT" 2>/dev/null; then
        check "Commits are in logical order (config before settings)" "0"
    else
        check "Commits are in logical order (config before settings)" "1"
        echo "  ${YELLOW}Config should come before settings in history${NC}"
    fi
else
    check "Commits are in logical order (config before settings)" "1"
    echo "  ${YELLOW}Could not verify commit order${NC}"
fi

# Check commit messages are descriptive (no single-word commits)
SHORT_COMMITS=$(git log --oneline main..feature/dashboard | awk -F' ' '{$1=""; print}' | awk '{if(length($0)<10) print}')
if [ -z "$SHORT_COMMITS" ]; then
    check "Commit messages are descriptive" "0"
else
    check "Commit messages are descriptive" "1"
    echo "  ${YELLOW}Some commit messages are too short${NC}"
fi

echo ""
echo "========================================="
if [ "$CHECKS_PASSED" -eq "$CHECKS_TOTAL" ]; then
    printf "%b\n" "${GREEN}All checks passed! ($CHECKS_PASSED/$CHECKS_TOTAL)${NC}"
    echo "========================================="
    echo ""
    echo "Excellent! You've mastered:"
    echo "  • Interactive rebase workflow"
    echo "  • Squashing related commits"
    echo "  • Reordering commits logically"
    echo "  • Cleaning commit history for review"
    echo ""
    echo "Continue to: Exercise 13 - Reflog Recovery"
    echo ""
    exit 0
else
    printf "%b\n" "${RED}Some checks failed. ($CHECKS_PASSED/$CHECKS_TOTAL passed)${NC}"
    echo "========================================="
    echo ""
    echo "Hints:"
    echo "  • Use 'git rebase -i main' to start interactive rebase"
    echo "  • Change 'pick' to 'squash' to combine commits"
    echo "  • Reorder lines to reorder commits"
    echo "  • Ensure config comes before settings"
    echo ""
    exit 1
fi
