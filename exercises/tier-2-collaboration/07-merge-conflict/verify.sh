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

echo "Verifying Exercise 07: Resolving Merge Conflicts"
echo ""

if [ ! -d ".git" ]; then
    check "Repository initialized" "1"
    exit 1
fi
check "Repository initialized" "0"

if git log --merges --oneline | grep -q "Merge"; then
    check "Merge commit exists" "0"
else
    check "Merge commit exists" "1"
    printf "%b\n" "  ${YELLOW}Complete the merge after resolving conflicts${NC}"
fi

if find . -type f -name "*.json" -o -name "*.js" -o -name "*.md" | xargs grep -l "<<<<<<" 2>/dev/null; then
    check "No conflict markers in any files" "1"
    printf "%b\n" "  ${YELLOW}Found conflict markers - remove all <<<<<<, =======, >>>>>>>${NC}"
else
    check "No conflict markers in any files" "0"
fi

if [ -f "config.json" ]; then
    HAS_LOGGING=$(grep -q "logging" config.json && echo "1" || echo "0")
    HAS_DATABASE=$(grep -q "database" config.json && echo "1" || echo "0")

    if [ "$HAS_LOGGING" = "1" ] && [ "$HAS_DATABASE" = "1" ]; then
        check "config.json contains changes from both branches" "0"
    else
        check "config.json contains changes from both branches" "1"
        printf "%b\n" "  ${YELLOW}Merge should preserve both 'logging' and 'database' fields${NC}"
    fi
else
    check "config.json contains changes from both branches" "1"
fi

if [ -z "$(git status --porcelain)" ]; then
    check "Working directory is clean" "0"
else
    check "Working directory is clean" "1"
    printf "%b\n" "  ${YELLOW}Stage and commit the resolved conflict${NC}"
fi

echo ""
echo "========================================="
if [ "$CHECKS_PASSED" -eq "$CHECKS_TOTAL" ]; then
    printf "%b\n" "${GREEN}All checks passed! ($CHECKS_PASSED/$CHECKS_TOTAL)${NC}"
    echo "========================================="
    echo ""
    echo "Excellent! You've mastered:"
    echo "  • Recognizing merge conflicts"
    echo "  • Understanding conflict markers"
    echo "  • Resolving conflicts thoughtfully"
    echo "  • Completing three-way merges"
    echo ""
    echo "Next: Exercise 08 - Branch from Branch"
    echo ""
    exit 0
else
    printf "%b\n" "${RED}Some checks failed. ($CHECKS_PASSED/$CHECKS_TOTAL passed)${NC}"
    echo "========================================="
    exit 1
fi
