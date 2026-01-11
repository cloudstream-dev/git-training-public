#!/usr/bin/env bash
set -uo pipefail  # No -e, we handle failures

# Exercise 01: Your First Git Repository
# Verification script

EXERCISE_DIR="exercise-work"

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

CHECKS_PASSED=0
CHECKS_TOTAL=0

# Helper function for checks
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

echo "Verifying Exercise 01: Your First Git Repository"
echo ""

# Check 1: Git repository initialized
if [ -d ".git" ]; then
    check "Git repository initialized" "0"
else
    check "Git repository initialized" "1"
    printf "%b\n" "  ${YELLOW}Hint: Run 'git init' in the exercise-work directory${NC}"
fi

# Check 2: User name configured
if git config user.name > /dev/null 2>&1; then
    USER_NAME=$(git config user.name)
    if [ "$USER_NAME" != "Your Name" ] && [ -n "$USER_NAME" ]; then
        check "User name configured" "0"
    else
        check "User name configured" "1"
        printf "%b\n" "  ${YELLOW}Hint: Use 'git config user.name \"Your Actual Name\"'${NC}"
    fi
else
    check "User name configured" "1"
    printf "%b\n" "  ${YELLOW}Hint: Use 'git config user.name \"Your Actual Name\"'${NC}"
fi

# Check 3: User email configured
if git config user.email > /dev/null 2>&1; then
    USER_EMAIL=$(git config user.email)
    if [ "$USER_EMAIL" != "you@example.com" ] && [ -n "$USER_EMAIL" ]; then
        check "User email configured" "0"
    else
        check "User email configured" "1"
        printf "%b\n" "  ${YELLOW}Hint: Use 'git config user.email \"your@email.com\"'${NC}"
    fi
else
    check "User email configured" "1"
    printf "%b\n" "  ${YELLOW}Hint: Use 'git config user.email \"your@email.com\"'${NC}"
fi

# Check 4: At least 3 commits exist
if [ -d ".git" ]; then
    COMMIT_COUNT=$(git rev-list --count HEAD 2>/dev/null || echo "0")
    if [ "$COMMIT_COUNT" -ge 3 ]; then
        check "At least 3 commits exist ($COMMIT_COUNT commits found)" "0"
    else
        check "At least 3 commits exist" "1"
        printf "%b\n" "  ${YELLOW}Found: $COMMIT_COUNT commits${NC}"
        printf "%b\n" "  ${YELLOW}Expected: At least 3 commits${NC}"
        printf "%b\n" "  ${YELLOW}Hint: Create commits with 'git commit -m \"type(scope): description\"'${NC}"
    fi
else
    COMMIT_COUNT=0
    check "At least 3 commits exist" "1"
fi

# Check 5: Commit messages follow conventions (check most recent 3)
if [ -d ".git" ] && [ "$COMMIT_COUNT" -ge 1 ]; then
    INVALID_MESSAGES=0
    COMMITS_TO_CHECK=$((COMMIT_COUNT < 3 ? COMMIT_COUNT : 3))

    for i in $(seq 0 $((COMMITS_TO_CHECK - 1))); do
        MSG=$(git log --skip=$i -1 --pretty=%s 2>/dev/null || echo "")
        # Check if message follows type(scope): format or type: format
        if ! echo "$MSG" | grep -Eq "^(feat|fix|docs|style|refactor|test|chore)(\([a-zA-Z0-9 -]+\))?: .{3,}"; then
            INVALID_MESSAGES=$((INVALID_MESSAGES + 1))
        fi
    done

    if [ "$INVALID_MESSAGES" -eq 0 ]; then
        check "Commit messages follow conventions" "0"
    else
        check "Commit messages follow conventions" "1"
        printf "%b\n" "  ${YELLOW}Found $INVALID_MESSAGES commit(s) not following format${NC}"
        printf "%b\n" "  ${YELLOW}Expected format: type(scope): description${NC}"
        printf "%b\n" "  ${YELLOW}Example: docs(readme): add initial project documentation${NC}"
        printf "%b\n" "  ${YELLOW}Valid types: feat, fix, docs, style, refactor, test, chore${NC}"
    fi
else
    check "Commit messages follow conventions" "1"
fi

# Check 6: README.md exists with content
if [ -f "README.md" ]; then
    if [ -s "README.md" ]; then
        LINE_COUNT=$(wc -l < "README.md" | tr -d ' ')
        if [ "$LINE_COUNT" -ge 3 ]; then
            check "README.md exists with content" "0"
        else
            check "README.md exists with content" "1"
            printf "%b\n" "  ${YELLOW}Found: $LINE_COUNT lines${NC}"
            printf "%b\n" "  ${YELLOW}Expected: At least 3 lines of content${NC}"
        fi
    else
        check "README.md exists with content" "1"
        printf "%b\n" "  ${YELLOW}README.md is empty${NC}"
    fi
else
    check "README.md exists with content" "1"
    echo "  ${YELLOW}README.md not found${NC}"
fi

# Check 7: Project structure created (src/main.js and config/settings.json)
STRUCTURE_GOOD=0
if [ -f "src/main.js" ] && [ -s "src/main.js" ]; then
    if [ -f "config/settings.json" ] && [ -s "config/settings.json" ]; then
        STRUCTURE_GOOD=1
    fi
fi

if [ "$STRUCTURE_GOOD" -eq 1 ]; then
    check "Project structure created" "0"
else
    check "Project structure created" "1"
    if [ ! -f "src/main.js" ]; then
        printf "%b\n" "  ${YELLOW}Missing: src/main.js${NC}"
    elif [ ! -s "src/main.js" ]; then
        printf "%b\n" "  ${YELLOW}src/main.js is empty${NC}"
    fi
    if [ ! -f "config/settings.json" ]; then
        printf "%b\n" "  ${YELLOW}Missing: config/settings.json${NC}"
    elif [ ! -s "config/settings.json" ]; then
        printf "%b\n" "  ${YELLOW}config/settings.json is empty${NC}"
    fi
fi

# Summary
echo ""
echo "========================================="
if [ "$CHECKS_PASSED" -eq "$CHECKS_TOTAL" ]; then
    printf "%b\n" "${GREEN}All checks passed! ($CHECKS_PASSED/$CHECKS_TOTAL)${NC}"
    echo "========================================="
    echo ""
    echo "Excellent work! You've successfully:"
    echo "  • Initialized a Git repository"
    echo "  • Configured Git with your identity"
    echo "  • Created well-formatted commits"
    echo "  • Built a basic project structure"
    echo ""
    echo "Next: Continue to Exercise 02 - Understanding the Staging Area"
    echo ""
    exit 0
else
    printf "%b\n" "${RED}Some checks failed. ($CHECKS_PASSED/$CHECKS_TOTAL passed)${NC}"
    echo "========================================="
    echo ""
    echo "Review the failures above and try again."
    echo "Need help? Check hints.md for guidance."
    echo ""
    exit 1
fi
