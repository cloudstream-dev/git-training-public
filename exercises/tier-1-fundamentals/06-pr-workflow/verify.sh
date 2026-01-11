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

echo "Verifying Exercise 06: Pull Request Workflow"
echo ""

if [ ! -d ".git" ]; then
    check "Repository initialized" "1"
    exit 1
fi
check "Repository initialized" "0"

if git show-ref --verify --quiet refs/heads/feature/user-dashboard; then
    check "Feature branch exists" "0"
    FEATURE_EXISTS=1
else
    check "Feature branch exists" "1"
    FEATURE_EXISTS=0
fi

if [ "$FEATURE_EXISTS" -eq 1 ]; then
    if echo "feature/user-dashboard" | grep -Eq "^feature/"; then
        check "Branch name follows conventions" "0"
    else
        check "Branch name follows conventions" "1"
    fi
else
    check "Branch name follows conventions" "1"
fi

if [ "$FEATURE_EXISTS" -eq 1 ]; then
    if git ls-remote origin feature/user-dashboard &>/dev/null; then
        check "Feature branch pushed to remote" "0"
    else
        check "Feature branch pushed to remote" "1"
        printf "%b\n" "  ${YELLOW}Push with: git push -u origin feature/user-dashboard${NC}"
    fi
else
    check "Feature branch pushed to remote" "1"
fi

if [ "$FEATURE_EXISTS" -eq 1 ]; then
    if git branch -vv | grep "feature/user-dashboard" | grep -q "origin/feature/user-dashboard"; then
        check "Branch tracks remote" "0"
    else
        check "Branch tracks remote" "1"
        printf "%b\n" "  ${YELLOW}Use -u flag when pushing${NC}"
    fi
else
    check "Branch tracks remote" "1"
fi

if [ -f "PR-DESCRIPTION.md" ]; then
    check "PR description file exists" "0"
    PR_EXISTS=1
else
    check "PR description file exists" "1"
    printf "%b\n" "  ${YELLOW}Create: PR-DESCRIPTION.md with PR details${NC}"
    PR_EXISTS=0
fi

if [ "$PR_EXISTS" -eq 1 ]; then
    HAS_SUMMARY=0
    HAS_CHANGES=0
    HAS_TESTING=0

    if grep -qi "summary" PR-DESCRIPTION.md; then
        HAS_SUMMARY=1
    fi
    if grep -qi "changes" PR-DESCRIPTION.md; then
        HAS_CHANGES=1
    fi
    if grep -qi "testing" PR-DESCRIPTION.md; then
        HAS_TESTING=1
    fi

    if [ "$HAS_SUMMARY" -eq 1 ] && [ "$HAS_CHANGES" -eq 1 ] && [ "$HAS_TESTING" -eq 1 ]; then
        check "PR description has required sections" "0"
    else
        check "PR description has required sections" "1"
        printf "%b\n" "  ${YELLOW}Include: Summary, Changes, Testing sections${NC}"
    fi
else
    check "PR description has required sections" "1"
fi

if [ "$FEATURE_EXISTS" -eq 1 ]; then
    git checkout -q feature/user-dashboard 2>/dev/null
    COMMITS=$(git log origin/main..HEAD --oneline 2>/dev/null || echo "")
    INVALID=0

    if [ -n "$COMMITS" ]; then
        while IFS= read -r line; do
            MSG=$(echo "$line" | cut -d' ' -f2-)
            if ! echo "$MSG" | grep -Eq "^(feat|fix|docs|style|refactor|test|chore)(\([a-z]+\))?: .+"; then
                INVALID=$((INVALID + 1))
            fi
        done <<< "$COMMITS"

        if [ "$INVALID" -eq 0 ]; then
            check "Commits follow conventions" "0"
        else
            check "Commits follow conventions" "1"
            printf "%b\n" "  ${YELLOW}All commits should follow: type(scope): description${NC}"
        fi
    else
        check "Commits follow conventions" "1"
    fi
else
    check "Commits follow conventions" "1"
fi

echo ""
echo "========================================="
if [ "$CHECKS_PASSED" -eq "$CHECKS_TOTAL" ]; then
    printf "%b\n" "${GREEN}All checks passed! ($CHECKS_PASSED/$CHECKS_TOTAL)${NC}"
    echo "========================================="
    echo ""
    echo "Outstanding work! You've mastered:"
    echo "  • Pull request preparation"
    echo "  • Writing clear PR descriptions"
    echo "  • Following CloudStream conventions"
    echo "  • Complete feature development cycle"
    echo ""
    echo "🎉 TIER 1 COMPLETE! 🎉"
    echo ""
    echo "You've mastered Git fundamentals!"
    echo "Ready for team collaboration workflows?"
    echo ""
    echo "Continue to: Tier 2 - Collaboration"
    echo ""
    exit 0
else
    printf "%b\n" "${RED}Some checks failed. ($CHECKS_PASSED/$CHECKS_TOTAL passed)${NC}"
    echo "========================================="
    exit 1
fi
