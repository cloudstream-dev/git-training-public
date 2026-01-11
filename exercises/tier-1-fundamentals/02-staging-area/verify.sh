#!/usr/bin/env bash
set -uo pipefail

# Exercise 02: Understanding the Staging Area
# Verification script

EXERCISE_DIR="exercise-work"

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

CHECKS_PASSED=0
CHECKS_TOTAL=0

check() {
    local description="$1"
    local result="$2"
    CHECKS_TOTAL=$((CHECKS_TOTAL + 1))

    if [ "$result" = "0" ]; then
        printf "%b\n" "${GREEN}✓${NC} $description"
        CHECKS_PASSED=$((CHECKS_PASSED + 1))
        return 0
    else
        printf "%b\n" "${RED}✗${NC} $description"
        return 1
    fi
}

# Verify exercise directory exists
if [ ! -d "$EXERCISE_DIR" ]; then
    printf "%b\n" "${RED}Error: Exercise directory '$EXERCISE_DIR' not found.${NC}"
    echo "Run './setup.sh' first to create the exercise environment."
    exit 1
fi

cd "$EXERCISE_DIR"

echo "Verifying Exercise 02: Understanding the Staging Area"
echo ""

# Check 1: Repository initialized
if [ -d ".git" ]; then
    check "Repository initialized" "0"
else
    check "Repository initialized" "1"
    exit 1
fi

# Get initial commit count (should be 1 from setup)
INITIAL_COMMITS=1
TOTAL_COMMITS=$(git rev-list --count HEAD 2>/dev/null || echo "0")
NEW_COMMITS=$((TOTAL_COMMITS - INITIAL_COMMITS))

# Check 2: Exactly 3 new commits
if [ "$NEW_COMMITS" -eq 3 ]; then
    check "Exactly 3 new commits since setup" "0"
elif [ "$NEW_COMMITS" -lt 3 ]; then
    check "Exactly 3 new commits since setup" "1"
    printf "%b\n" "  ${YELLOW}Found: $NEW_COMMITS new commits${NC}"
    printf "%b\n" "  ${YELLOW}Expected: 3 separate commits (fix, feat, docs)${NC}"
else
    check "Exactly 3 new commits since setup" "1"
    printf "%b\n" "  ${YELLOW}Found: $NEW_COMMITS new commits${NC}"
    printf "%b\n" "  ${YELLOW}Expected: Exactly 3 commits - you may have too many${NC}"
fi

# Check 3: First new commit is a fix (contains bugfix.js)
if [ "$NEW_COMMITS" -ge 1 ]; then
    FIRST_COMMIT=$(git log --skip=$((INITIAL_COMMITS)) -1 --pretty=%H 2>/dev/null)
    FIRST_MSG=$(git log --skip=$((INITIAL_COMMITS)) -1 --pretty=%s 2>/dev/null)
    FIRST_FILES=$(git show --name-only --format="" "$FIRST_COMMIT" 2>/dev/null)

    if echo "$FIRST_FILES" | grep -q "bugfix.js" && echo "$FIRST_MSG" | grep -Eq "^fix"; then
        check "First commit is a fix (bugfix.js)" "0"
    else
        check "First commit is a fix (bugfix.js)" "1"
        printf "%b\n" "  ${YELLOW}Expected: First commit should contain bugfix.js with 'fix' type${NC}"
        printf "%b\n" "  ${YELLOW}Found: $FIRST_MSG${NC}"
    fi
else
    check "First commit is a fix (bugfix.js)" "1"
fi

# Check 4: Second new commit is a feature (contains feature.js)
if [ "$NEW_COMMITS" -ge 2 ]; then
    SECOND_COMMIT=$(git log --skip=$((INITIAL_COMMITS + 1)) -1 --pretty=%H 2>/dev/null)
    SECOND_MSG=$(git log --skip=$((INITIAL_COMMITS + 1)) -1 --pretty=%s 2>/dev/null)
    SECOND_FILES=$(git show --name-only --format="" "$SECOND_COMMIT" 2>/dev/null)

    if echo "$SECOND_FILES" | grep -q "feature.js" && echo "$SECOND_MSG" | grep -Eq "^feat"; then
        check "Second commit is a feature (feature.js)" "0"
    else
        check "Second commit is a feature (feature.js)" "1"
        printf "%b\n" "  ${YELLOW}Expected: Second commit should contain feature.js with 'feat' type${NC}"
        printf "%b\n" "  ${YELLOW}Found: $SECOND_MSG${NC}"
    fi
else
    check "Second commit is a feature (feature.js)" "1"
fi

# Check 5: Third new commit is docs (contains docs.md)
if [ "$NEW_COMMITS" -ge 3 ]; then
    THIRD_COMMIT=$(git log --skip=$((INITIAL_COMMITS + 2)) -1 --pretty=%H 2>/dev/null)
    THIRD_MSG=$(git log --skip=$((INITIAL_COMMITS + 2)) -1 --pretty=%s 2>/dev/null)
    THIRD_FILES=$(git show --name-only --format="" "$THIRD_COMMIT" 2>/dev/null)

    if echo "$THIRD_FILES" | grep -q "docs.md" && echo "$THIRD_MSG" | grep -Eq "^docs"; then
        check "Third commit is docs (docs.md)" "0"
    else
        check "Third commit is docs (docs.md)" "1"
        printf "%b\n" "  ${YELLOW}Expected: Third commit should contain docs.md with 'docs' type${NC}"
        printf "%b\n" "  ${YELLOW}Found: $THIRD_MSG${NC}"
    fi
else
    check "Third commit is docs (docs.md)" "1"
fi

# Check 6: Working directory is clean
if [ -z "$(git status --porcelain)" ]; then
    check "Working directory is clean" "0"
else
    check "Working directory is clean" "1"
    printf "%b\n" "  ${YELLOW}You still have uncommitted changes${NC}"
    printf "%b\n" "  ${YELLOW}Run 'git status' to see what remains${NC}"
fi

# Summary
echo ""
echo "========================================="
if [ "$CHECKS_PASSED" -eq "$CHECKS_TOTAL" ]; then
    printf "%b\n" "${GREEN}All checks passed! ($CHECKS_PASSED/$CHECKS_TOTAL)${NC}"
    echo "========================================="
    echo ""
    echo "Excellent work! You've mastered:"
    echo "  • Selective staging of files"
    echo "  • Creating atomic commits"
    echo "  • Composing clean, logical commit history"
    echo "  • Using the staging area effectively"
    echo ""
    echo "Next: Continue to Exercise 03 - Basic Branching"
    echo ""
    exit 0
else
    printf "%b\n" "${RED}Some checks failed. ($CHECKS_PASSED/$CHECKS_TOTAL passed)${NC}"
    echo "========================================="
    echo ""
    echo "Review the failures above and try again."
    echo "Remember: Create 3 separate commits in this order:"
    echo "  1. fix(scope): ... (bugfix.js only)"
    echo "  2. feat(scope): ... (feature.js only)"
    echo "  3. docs(scope): ... (docs.md only)"
    echo ""
    exit 1
fi
