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

echo "Verifying Exercise 08: Branch from Branch"
echo ""

if [ ! -d ".git" ]; then
    check "Repository initialized" "1"
    exit 1
fi
check "Repository initialized" "0"

if git show-ref --verify --quiet refs/heads/feature/authentication; then
    check "feature/authentication exists" "0"
    AUTH_EXISTS=1
else
    check "feature/authentication exists" "1"
    AUTH_EXISTS=0
fi

if git show-ref --verify --quiet refs/heads/feature/user-dashboard; then
    check "feature/user-dashboard exists" "0"
    DASHBOARD_EXISTS=1
else
    check "feature/user-dashboard exists" "1"
    printf "%b\n" "  ${YELLOW}Create from feature/authentication: git switch feature/authentication && git switch -c feature/user-dashboard${NC}"
    DASHBOARD_EXISTS=0
fi

if [ "$DASHBOARD_EXISTS" -eq 1 ]; then
    git checkout -q feature/user-dashboard 2>/dev/null
    if [ -f "dashboard.js" ] && [ -f "dashboard.css" ]; then
        check "Dashboard branch has dashboard files" "0"
    else
        check "Dashboard branch has dashboard files" "1"
        printf "%b\n" "  ${YELLOW}Add dashboard.js and dashboard.css on feature/user-dashboard${NC}"
    fi
else
    check "Dashboard branch has dashboard files" "1"
fi

if [ "$DASHBOARD_EXISTS" -eq 1 ]; then
    if [ -f "auth.js" ] && [ -f "session.js" ]; then
        check "Dashboard branch includes auth changes" "0"
    else
        check "Dashboard branch includes auth changes" "1"
        printf "%b\n" "  ${YELLOW}Dashboard should be created FROM feature/authentication${NC}"
    fi
else
    check "Dashboard branch includes auth changes" "1"
fi

git checkout -q main 2>/dev/null
MAIN_FILES=$(ls *.js 2>/dev/null | wc -l)
if [ "$MAIN_FILES" -eq 1 ]; then
    check "Main branch unchanged" "0"
else
    check "Main branch unchanged" "1"
    printf "%b\n" "  ${YELLOW}Main should only have app.js${NC}"
fi

if [ "$DASHBOARD_EXISTS" -eq 1 ]; then
    DASHBOARD_BASE=$(git merge-base main feature/user-dashboard)
    AUTH_BASE=$(git merge-base main feature/authentication)
    if [ "$DASHBOARD_BASE" = "$AUTH_BASE" ]; then
        check "Proper branch hierarchy" "0"
    else
        check "Proper branch hierarchy" "1"
        printf "%b\n" "  ${YELLOW}Dashboard should branch from authentication${NC}"
    fi
else
    check "Proper branch hierarchy" "1"
fi

echo ""
echo "========================================="
if [ "$CHECKS_PASSED" -eq "$CHECKS_TOTAL" ]; then
    printf "%b\n" "${GREEN}All checks passed! ($CHECKS_PASSED/$CHECKS_TOTAL)${NC}"
    echo "========================================="
    echo ""
    echo "Excellent! You've mastered:"
    echo "  • Branching from feature branches"
    echo "  • Managing branch dependencies"
    echo "  • Maintaining independent work"
    echo ""
    echo "Next: Exercise 09 - Stash Basics"
    echo ""
    exit 0
else
    printf "%b\n" "${RED}Some checks failed. ($CHECKS_PASSED/$CHECKS_TOTAL passed)${NC}"
    echo "========================================="
    exit 1
fi
