#!/usr/bin/env bash
# CloudStream Git Training - Grading Functions Library
# Shared utilities for automated grading

# Colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Check if a commit message follows CloudStream conventions
# Returns 0 if valid, 1 if invalid
check_commit_message() {
    local message="$1"
    # Check format: type(scope): description or type: description
    # Allows spaces, capitals, numbers, hyphens in scope
    # Requires at least 3 characters in description
    if echo "$message" | grep -Eq "^(feat|fix|docs|style|refactor|test|chore)(\([a-zA-Z0-9 -]+\))?: .{3,}"; then
        return 0
    else
        return 1
    fi
}

# Check if a branch name follows CloudStream conventions
# Returns 0 if valid, 1 if invalid
check_branch_name() {
    local branch_name="$1"
    # Valid prefixes: feature/, bugfix/, hotfix/
    if echo "$branch_name" | grep -Eq "^(feature|bugfix|hotfix)/[a-z0-9-]+$"; then
        return 0
    # Also allow main/master
    elif [ "$branch_name" = "main" ] || [ "$branch_name" = "master" ]; then
        return 0
    else
        return 1
    fi
}

# Analyze commit quality in a repository
# Sets global variables: TOTAL_COMMITS, VALID_COMMITS, INVALID_COMMITS, COMMIT_ISSUES
analyze_commit_quality() {
    local repo_dir="$1"
    cd "$repo_dir" || return 1

    TOTAL_COMMITS=$(git rev-list --count --all 2>/dev/null || echo "0")
    VALID_COMMITS=0
    INVALID_COMMITS=0
    COMMIT_ISSUES=""

    if [ "$TOTAL_COMMITS" -eq 0 ]; then
        return 1
    fi

    # Check each commit message
    while IFS= read -r commit_sha; do
        local message
        message=$(git log -1 --pretty=%s "$commit_sha")
        if check_commit_message "$message"; then
            VALID_COMMITS=$((VALID_COMMITS + 1))
        else
            INVALID_COMMITS=$((INVALID_COMMITS + 1))
            COMMIT_ISSUES="${COMMIT_ISSUES}  - Invalid format: \"$message\"\n"
        fi
    done < <(git rev-list --all)

    return 0
}

# Analyze branch hygiene in a repository
# Sets global variables: TOTAL_BRANCHES, VALID_BRANCHES, INVALID_BRANCHES, BRANCH_ISSUES
analyze_branch_hygiene() {
    local repo_dir="$1"
    cd "$repo_dir" || return 1

    TOTAL_BRANCHES=$(git branch -a | grep -v "HEAD" | wc -l | tr -d ' ')
    VALID_BRANCHES=0
    INVALID_BRANCHES=0
    BRANCH_ISSUES=""

    if [ "$TOTAL_BRANCHES" -eq 0 ]; then
        return 1
    fi

    # Check each branch name
    while IFS= read -r branch; do
        # Clean up branch name (remove * and whitespace)
        branch=$(echo "$branch" | sed 's/^[* ]*//' | sed 's/remotes\/origin\///')

        # Skip HEAD references
        if echo "$branch" | grep -q "HEAD"; then
            continue
        fi

        if check_branch_name "$branch"; then
            VALID_BRANCHES=$((VALID_BRANCHES + 1))
        else
            INVALID_BRANCHES=$((INVALID_BRANCHES + 1))
            BRANCH_ISSUES="${BRANCH_ISSUES}  - Invalid name: \"$branch\"\n"
        fi
    done < <(git branch -a)

    return 0
}

# Run a verify.sh script and capture results
# Returns 0 if pass, 1 if fail
# Sets global variables: EXERCISE_PASSED, EXERCISE_OUTPUT
run_exercise_verification() {
    local exercise_dir="$1"
    local verify_script="$exercise_dir/verify.sh"

    if [ ! -f "$verify_script" ]; then
        EXERCISE_PASSED=1
        EXERCISE_OUTPUT="Error: verify.sh not found"
        return 1
    fi

    # Run verify.sh and capture output
    EXERCISE_OUTPUT=$(cd "$exercise_dir" && bash ./verify.sh 2>&1)
    EXERCISE_PASSED=$?

    return $EXERCISE_PASSED
}

# Calculate score based on rubric
# Parameters: correctness_points, commit_quality_points, branch_hygiene_points, time_points
# Returns total score
calculate_total_score() {
    local correctness=$1
    local commit_quality=$2
    local branch_hygiene=$3
    local time_management=$4

    local total=$((correctness + commit_quality + branch_hygiene + time_management))
    echo "$total"
}

# Generate a summary line for an exercise result
# Parameters: exercise_name, passed (0 or 1), details
format_exercise_result() {
    local exercise_name="$1"
    local passed="$2"
    local details="$3"

    if [ "$passed" -eq 0 ]; then
        printf "%b\n" "  ${GREEN}✅ $exercise_name: PASS${NC} $details"
    else
        printf "%b\n" "  ${RED}❌ $exercise_name: FAIL${NC} $details"
    fi
}

# Generate grading report header
# Parameters: candidate_name, date
print_report_header() {
    local candidate_name="$1"
    local date="$2"

    echo "============================================"
    echo "GRADING REPORT: $candidate_name"
    echo "Date: $date"
    echo "============================================"
    echo ""
}

# Generate grading report footer
# Parameters: total_score, pass_threshold
print_report_footer() {
    local total_score="$1"
    local pass_threshold="${2:-70}"

    echo ""
    echo "============================================"
    if [ "$total_score" -ge "$pass_threshold" ]; then
        printf "%b\n" "${GREEN}TOTAL SCORE: $total_score/100 (PASS)${NC}"
    else
        printf "%b\n" "${RED}TOTAL SCORE: $total_score/100 (FAIL - threshold $pass_threshold)${NC}"
    fi
    echo "============================================"
}

# Export report to file
# Parameters: report_content, output_file
save_report_to_file() {
    local report_content="$1"
    local output_file="$2"

    echo "$report_content" > "$output_file"
    printf "%b\n" "${GREEN}Report saved to: $output_file${NC}"
}

# Extract candidate name from GitHub URL or path
# Returns cleaned candidate name
extract_candidate_name() {
    local input="$1"

    # Extract from GitHub URL: https://github.com/username/repo -> username
    if echo "$input" | grep -q "github.com"; then
        echo "$input" | sed 's/.*github\.com\///' | sed 's/\/.*//' | sed 's/\.git$//'
    # Extract from local path: /path/to/repo -> repo
    else
        basename "$input"
    fi
}

# Check if repository exists and is valid
# Returns 0 if valid, 1 if not
validate_repository() {
    local repo_dir="$1"

    if [ ! -d "$repo_dir" ]; then
        printf "%b\n" "${RED}Error: Directory does not exist: $repo_dir${NC}"
        return 1
    fi

    if [ ! -d "$repo_dir/.git" ]; then
        printf "%b\n" "${RED}Error: Not a git repository: $repo_dir${NC}"
        return 1
    fi

    return 0
}

# Clone repository from GitHub URL to temp directory
# Parameters: github_url, temp_dir
# Returns 0 if successful, 1 if failed
clone_repository() {
    local github_url="$1"
    local temp_dir="$2"

    printf "%b\n" "${BLUE}Cloning repository from: $github_url${NC}"

    if git clone -q "$github_url" "$temp_dir" 2>/dev/null; then
        printf "%b\n" "${GREEN}✓ Repository cloned successfully${NC}"
        return 0
    else
        printf "%b\n" "${RED}✗ Failed to clone repository${NC}"
        return 1
    fi
}
