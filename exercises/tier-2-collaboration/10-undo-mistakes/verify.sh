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

echo "Verifying Exercise 10: Undo Mistakes"
echo ""

if [ ! -d ".git" ]; then
    check "Repository initialized" "1"
    exit 1
fi
check "Repository initialized" "0"

# Check if commit message was corrected (should say "authentication" not "autentication")
if git log --all --oneline | grep -q "authentication"; then
    if ! git log --all --oneline | grep -q "autentication"; then
        check "Commit message was corrected" "0"
    else
        check "Commit message was corrected" "1"
        printf "%b\n" "  ${YELLOW}Use 'git commit --amend' to fix the typo${NC}"
    fi
else
    check "Commit message was corrected" "1"
    printf "%b\n" "  ${YELLOW}Fix 'autentication' to 'authentication'${NC}"
fi

# Check that reset operations were performed (this is implicit - we check end state)
# If staged-file.txt is not staged, they used reset correctly
if ! git diff --cached --name-only | grep -q "staged-file.txt"; then
    check "Reset operations performed correctly" "0"
else
    check "Reset operations performed correctly" "1"
    printf "%b\n" "  ${YELLOW}Unstage files with 'git reset HEAD <file>'${NC}"
fi

# Check for revert commit
if git log --all --oneline | grep -qi "revert"; then
    check "Revert commit exists" "0"
else
    check "Revert commit exists" "1"
    printf "%b\n" "  ${YELLOW}Use 'git revert <commit>' to undo temp-feature commit${NC}"
fi

# Check working directory is clean
if [ -z "$(git status --porcelain)" ]; then
    check "Working directory is clean" "0"
else
    check "Working directory is clean" "1"
    printf "%b\n" "  ${YELLOW}Commit or discard all changes${NC}"
fi

echo ""
echo "========================================="
if [ "$CHECKS_PASSED" -eq "$CHECKS_TOTAL" ]; then
    printf "%b\n" "${GREEN}All checks passed! ($CHECKS_PASSED/$CHECKS_TOTAL)${NC}"
    echo "========================================="
    echo ""
    echo "Excellent! You've mastered:"
    echo "  • Amending commits"
    echo "  • Using reset safely"
    echo "  • Reverting published commits"
    echo "  • Choosing the right undo tool"
    echo ""
    echo "Next: Exercise 11 - Rebase Basics"
    echo ""
    exit 0
else
    printf "%b\n" "${RED}Some checks failed. ($CHECKS_PASSED/$CHECKS_TOTAL passed)${NC}"
    echo "========================================="
    exit 1
fi
