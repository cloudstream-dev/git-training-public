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

echo "Verifying Exercise 05: Remote Basics"
echo ""

if [ ! -d ".git" ]; then
    check "Repository initialized" "1"
    exit 1
fi
check "Repository initialized" "0"

if git remote | grep -q "origin"; then
    check "Remote 'origin' configured" "0"
else
    check "Remote 'origin' configured" "1"
    printf "%b\n" "  ${YELLOW}Hint: git remote add origin ../remote.git${NC}"
fi

if git ls-remote origin main &>/dev/null; then
    check "Main branch pushed to remote" "0"
else
    check "Main branch pushed to remote" "1"
    printf "%b\n" "  ${YELLOW}Hint: git push -u origin main${NC}"
fi

if git branch -vv | grep "main" | grep -q "origin/main"; then
    check "Main branch tracks origin/main" "0"
else
    check "Main branch tracks origin/main" "1"
    printf "%b\n" "  ${YELLOW}Use -u flag when pushing: git push -u origin main${NC}"
fi

if git show-ref --verify --quiet refs/heads/feature/api-integration; then
    check "Feature branch exists locally" "0"
    FEATURE_EXISTS=1
else
    check "Feature branch exists locally" "1"
    printf "%b\n" "  ${YELLOW}Create: git switch -c feature/api-integration${NC}"
    FEATURE_EXISTS=0
fi

if [ "$FEATURE_EXISTS" -eq 1 ]; then
    if git ls-remote origin feature/api-integration &>/dev/null; then
        check "Feature branch pushed to remote" "0"
    else
        check "Feature branch pushed to remote" "1"
        printf "%b\n" "  ${YELLOW}Push with: git push -u origin feature/api-integration${NC}"
    fi

    if git branch -vv | grep "feature/api-integration" | grep -q "origin/feature/api-integration"; then
        check "Feature branch tracks remote" "0"
    else
        check "Feature branch tracks remote" "1"
        printf "%b\n" "  ${YELLOW}Use -u flag when pushing${NC}"
    fi
else
    check "Feature branch pushed to remote" "1"
    check "Feature branch tracks remote" "1"
fi

echo ""
echo "========================================="
if [ "$CHECKS_PASSED" -eq "$CHECKS_TOTAL" ]; then
    printf "%b\n" "${GREEN}All checks passed! ($CHECKS_PASSED/$CHECKS_TOTAL)${NC}"
    echo "========================================="
    echo ""
    echo "Excellent! You've mastered:"
    echo "  • Adding remote repositories"
    echo "  • Pushing branches to remotes"
    echo "  • Setting up tracking branches"
    echo "  • Local/remote synchronization"
    echo ""
    echo "Next: Exercise 06 - PR Workflow"
    echo ""
    exit 0
else
    printf "%b\n" "${RED}Some checks failed. ($CHECKS_PASSED/$CHECKS_TOTAL passed)${NC}"
    echo "========================================="
    exit 1
fi
