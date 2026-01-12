#!/usr/bin/env bash
set -uo pipefail  # No -e, we handle failures

# Exercise 01: Your First Git Repository
# Verification script

# Source the common library
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../../../lib/common.sh
source "$SCRIPT_DIR/../../../lib/common.sh"

EXERCISE_DIR="exercise-work"

# Verify exercise directory exists
validate_exercise_dir "$EXERCISE_DIR" "setup.sh"

cd "$EXERCISE_DIR"

echo "Verifying Exercise 01: Your First Git Repository"
echo ""

# Check 1: Git repository initialized
if [ -d ".git" ]; then
    check "Git repository initialized" "0"
else
    check "Git repository initialized" "1"
    print_hint "Hint: Run 'git init' in the exercise-work directory"
fi

# Check 2: User name configured
if git config user.name > /dev/null 2>&1; then
    USER_NAME=$(git config user.name)
    if [ "$USER_NAME" != "Your Name" ] && [ -n "$USER_NAME" ]; then
        check "User name configured" "0"
    else
        check "User name configured" "1"
        print_hint "Hint: Use 'git config user.name \"Your Actual Name\"'"
    fi
else
    check "User name configured" "1"
    print_hint "Hint: Use 'git config user.name \"Your Actual Name\"'"
fi

# Check 3: User email configured
if git config user.email > /dev/null 2>&1; then
    USER_EMAIL=$(git config user.email)
    if [ "$USER_EMAIL" != "you@example.com" ] && [ -n "$USER_EMAIL" ]; then
        check "User email configured" "0"
    else
        check "User email configured" "1"
        print_hint "Hint: Use 'git config user.email \"your@email.com\"'"
    fi
else
    check "User email configured" "1"
    print_hint "Hint: Use 'git config user.email \"your@email.com\"'"
fi

# Check 4: At least 3 commits exist
if [ -d ".git" ]; then
    COMMIT_COUNT=$(get_commit_count)
    if [ "$COMMIT_COUNT" -ge 3 ]; then
        check "At least 3 commits exist ($COMMIT_COUNT commits found)" "0"
    else
        check "At least 3 commits exist" "1"
        print_hint "Found: $COMMIT_COUNT commits"
        print_hint "Expected: At least 3 commits"
        print_hint "Hint: Create commits with 'git commit -m \"type(scope): description\"'"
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
        if ! is_valid_commit_message "$MSG"; then
            INVALID_MESSAGES=$((INVALID_MESSAGES + 1))
        fi
    done

    if [ "$INVALID_MESSAGES" -eq 0 ]; then
        check "Commit messages follow conventions" "0"
    else
        check "Commit messages follow conventions" "1"
        print_hint "Found $INVALID_MESSAGES commit(s) not following format"
        print_hint "Expected format: type(scope): description"
        print_hint "Example: docs(readme): add initial project documentation"
        print_hint "Valid types: feat, fix, docs, style, refactor, test, chore"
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
            print_hint "Found: $LINE_COUNT lines"
            print_hint "Expected: At least 3 lines of content"
        fi
    else
        check "README.md exists with content" "1"
        print_hint "README.md is empty"
    fi
else
    check "README.md exists with content" "1"
    print_hint "README.md not found"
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
        print_hint "Missing: src/main.js"
    elif [ ! -s "src/main.js" ]; then
        print_hint "src/main.js is empty"
    fi
    if [ ! -f "config/settings.json" ]; then
        print_hint "Missing: config/settings.json"
    elif [ ! -s "config/settings.json" ]; then
        print_hint "config/settings.json is empty"
    fi
fi

# Summary
if [ "$CHECKS_PASSED" -eq "$CHECKS_TOTAL" ]; then
    print_success_summary "$CHECKS_PASSED" "$CHECKS_TOTAL"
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
    print_failure_summary "$CHECKS_PASSED" "$CHECKS_TOTAL"
    echo "Review the failures above and try again."
    echo "Need help? Check hints.md for guidance."
    echo ""
    exit 1
fi
