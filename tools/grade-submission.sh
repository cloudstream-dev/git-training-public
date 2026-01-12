#!/usr/bin/env bash
# CloudStream Git Training - Automated Grading Script
# Grades a candidate's submission based on CloudStream rubric

set -uo pipefail

# Get the script's directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

# Source grading functions
# shellcheck source=lib/grading-functions.sh
source "$SCRIPT_DIR/lib/grading-functions.sh"

# Configuration
REQUIRED_TIER1_EXERCISES=("01-first-repo" "02-staging-area" "03-basic-branching" "04-simple-merge" "05-remote-basics" "06-pr-workflow")
PASS_THRESHOLD=70
REPORTS_DIR="$REPO_ROOT/reports"

# Create reports directory if it doesn't exist
mkdir -p "$REPORTS_DIR"

# Usage information
usage() {
    echo "Usage: $0 <github-url-or-local-path> [options]"
    echo ""
    echo "Options:"
    echo "  -h, --help              Show this help message"
    echo "  -o, --output FILE       Save report to specified file"
    echo "  -t, --threshold N       Set pass threshold (default: 70)"
    echo ""
    echo "Examples:"
    echo "  $0 https://github.com/candidate/git-training-submission"
    echo "  $0 /path/to/local/repo"
    echo "  $0 https://github.com/candidate/repo -o custom-report.txt"
    echo ""
    exit 1
}

# Parse arguments
if [ $# -eq 0 ]; then
    usage
fi

SUBMISSION_INPUT="$1"
shift

OUTPUT_FILE=""
while [ $# -gt 0 ]; do
    case "$1" in
        -h|--help)
            usage
            ;;
        -o|--output)
            OUTPUT_FILE="$2"
            shift 2
            ;;
        -t|--threshold)
            PASS_THRESHOLD="$2"
            shift 2
            ;;
        *)
            printf "%b\n" "${RED}Unknown option: $1${NC}"
            usage
            ;;
    esac
done

# Extract candidate name and sanitize for security (prevent path traversal)
CANDIDATE_NAME=$(extract_candidate_name "$SUBMISSION_INPUT")
CANDIDATE_NAME=$(printf '%s\n' "$CANDIDATE_NAME" | tr -cd '[:alnum:]._-')
GRADING_DATE=$(date +"%Y-%m-%d")

# Determine if we need to clone or use existing directory
WORK_DIR=""
CLEANUP_REQUIRED=false

if echo "$SUBMISSION_INPUT" | grep -q "^https://\|^git@"; then
    # It's a GitHub URL - clone to temp directory
    TEMP_DIR=$(mktemp -d)
    WORK_DIR="$TEMP_DIR/$CANDIDATE_NAME"

    if ! clone_repository "$SUBMISSION_INPUT" "$WORK_DIR"; then
        printf "%b\n" "${RED}Failed to clone repository. Exiting.${NC}"
        exit 1
    fi

    CLEANUP_REQUIRED=true
else
    # It's a local path
    WORK_DIR="$SUBMISSION_INPUT"

    if ! validate_repository "$WORK_DIR"; then
        exit 1
    fi
fi

# Start grading
printf "%b\n" "${BLUE}========================================${NC}"
printf "%b\n" "${BLUE}CloudStream Git Training - Grading${NC}"
printf "%b\n" "${BLUE}========================================${NC}"
echo ""

# Initialize report
REPORT=""
REPORT+="============================================\n"
REPORT+="GRADING REPORT: $CANDIDATE_NAME\n"
REPORT+="Date: $GRADING_DATE\n"
REPORT+="============================================\n\n"

# ===========================================
# PART 1: Exercise Verification (40 points)
# ===========================================
printf "%b\n" "${BLUE}Part 1: Verifying Required Exercises${NC}"
echo ""

CORRECTNESS_SCORE=0
CORRECTNESS_MAX=40
EXERCISES_PASSED=0
EXERCISES_TOTAL=${#REQUIRED_TIER1_EXERCISES[@]}

REPORT+="## Tier 1 Exercises (40 points - Correctness)\n\n"

for exercise in "${REQUIRED_TIER1_EXERCISES[@]}"; do
    exercise_path="$WORK_DIR/exercises/tier-1-fundamentals/$exercise"

    if [ -d "$exercise_path" ]; then
        if run_exercise_verification "$exercise_path"; then
            EXERCISES_PASSED=$((EXERCISES_PASSED + 1))
            format_exercise_result "$exercise" 0 "(all checks passed)"
            REPORT+="  ✅ $exercise: PASS (all checks passed)\n"
        else
            format_exercise_result "$exercise" 1 "(failed verification)"
            REPORT+="  ❌ $exercise: FAIL (failed verification)\n"
        fi
    else
        format_exercise_result "$exercise" 1 "(directory not found)"
        REPORT+="  ❌ $exercise: FAIL (directory not found)\n"
    fi
done

# Calculate correctness score (proportional)
if [ "$EXERCISES_TOTAL" -gt 0 ]; then
    CORRECTNESS_SCORE=$(awk "BEGIN {printf \"%.0f\", ($EXERCISES_PASSED / $EXERCISES_TOTAL) * $CORRECTNESS_MAX}")
fi

echo ""
printf "%b\n" "Exercises Passed: $EXERCISES_PASSED/$EXERCISES_TOTAL"
printf "%b\n" "${BLUE}Correctness Score: $CORRECTNESS_SCORE/$CORRECTNESS_MAX${NC}"
echo ""

REPORT+="\nExercises Passed: $EXERCISES_PASSED/$EXERCISES_TOTAL\n"
REPORT+="Correctness Score: $CORRECTNESS_SCORE/$CORRECTNESS_MAX\n\n"

# ===========================================
# PART 2: Commit Quality (25 points)
# ===========================================
printf "%b\n" "${BLUE}Part 2: Analyzing Commit Quality${NC}"
echo ""

COMMIT_QUALITY_SCORE=0
COMMIT_QUALITY_MAX=25

if analyze_commit_quality "$WORK_DIR"; then
    printf "%b\n" "Total Commits: $TOTAL_COMMITS"
    printf "%b\n" "Valid Format: $VALID_COMMITS"
    printf "%b\n" "Invalid Format: $INVALID_COMMITS"

    # Calculate score (proportional)
    if [ "$TOTAL_COMMITS" -gt 0 ]; then
        COMMIT_QUALITY_SCORE=$(awk "BEGIN {printf \"%.0f\", ($VALID_COMMITS / $TOTAL_COMMITS) * $COMMIT_QUALITY_MAX}")
    fi

    printf "%b\n" "${BLUE}Commit Quality Score: $COMMIT_QUALITY_SCORE/$COMMIT_QUALITY_MAX${NC}"

    REPORT+="## Commit Quality (25 points)\n\n"
    REPORT+="Total Commits: $TOTAL_COMMITS\n"
    REPORT+="Valid Format: $VALID_COMMITS\n"
    REPORT+="Invalid Format: $INVALID_COMMITS\n"

    if [ "$INVALID_COMMITS" -gt 0 ]; then
        printf "%b\n" "${YELLOW}Issues found:${NC}"
        printf "%b" "$COMMIT_ISSUES"

        REPORT+="\nIssues found:\n"
        REPORT+="$COMMIT_ISSUES"
    fi

    REPORT+="\nCommit Quality Score: $COMMIT_QUALITY_SCORE/$COMMIT_QUALITY_MAX\n\n"
else
    printf "%b\n" "${RED}Failed to analyze commits${NC}"
    REPORT+="## Commit Quality (25 points)\n\nFailed to analyze commits\n\n"
fi

echo ""

# ===========================================
# PART 3: Branch Hygiene (20 points)
# ===========================================
printf "%b\n" "${BLUE}Part 3: Analyzing Branch Hygiene${NC}"
echo ""

BRANCH_HYGIENE_SCORE=0
BRANCH_HYGIENE_MAX=20

if analyze_branch_hygiene "$WORK_DIR"; then
    printf "%b\n" "Total Branches: $TOTAL_BRANCHES"
    printf "%b\n" "Valid Names: $VALID_BRANCHES"
    printf "%b\n" "Invalid Names: $INVALID_BRANCHES"

    # Calculate score (proportional)
    if [ "$TOTAL_BRANCHES" -gt 0 ]; then
        BRANCH_HYGIENE_SCORE=$(awk "BEGIN {printf \"%.0f\", ($VALID_BRANCHES / $TOTAL_BRANCHES) * $BRANCH_HYGIENE_MAX}")
    fi

    printf "%b\n" "${BLUE}Branch Hygiene Score: $BRANCH_HYGIENE_SCORE/$BRANCH_HYGIENE_MAX${NC}"

    REPORT+="## Branch Hygiene (20 points)\n\n"
    REPORT+="Total Branches: $TOTAL_BRANCHES\n"
    REPORT+="Valid Names: $VALID_BRANCHES\n"
    REPORT+="Invalid Names: $INVALID_BRANCHES\n"

    if [ "$INVALID_BRANCHES" -gt 0 ]; then
        printf "%b\n" "${YELLOW}Issues found:${NC}"
        printf "%b" "$BRANCH_ISSUES"

        REPORT+="\nIssues found:\n"
        REPORT+="$BRANCH_ISSUES"
    fi

    REPORT+="\nBranch Hygiene Score: $BRANCH_HYGIENE_SCORE/$BRANCH_HYGIENE_MAX\n\n"
else
    printf "%b\n" "${RED}Failed to analyze branches${NC}"
    REPORT+="## Branch Hygiene (20 points)\n\nFailed to analyze branches\n\n"
fi

echo ""

# ===========================================
# PART 4: Time Management (15 points)
# ===========================================
# Note: This is a placeholder - actual time tracking would require submission timestamps
TIME_MANAGEMENT_SCORE=15
TIME_MANAGEMENT_MAX=15

printf "%b\n" "${BLUE}Part 4: Time Management${NC}"
printf "%b\n" "Score: $TIME_MANAGEMENT_SCORE/$TIME_MANAGEMENT_MAX (manual review required)"
echo ""

REPORT+="## Time Management (15 points)\n\n"
REPORT+="Score: $TIME_MANAGEMENT_SCORE/$TIME_MANAGEMENT_MAX\n"
REPORT+="Note: Manual review required for accurate time assessment\n\n"

# ===========================================
# Calculate Final Score
# ===========================================
TOTAL_SCORE=$(calculate_total_score "$CORRECTNESS_SCORE" "$COMMIT_QUALITY_SCORE" "$BRANCH_HYGIENE_SCORE" "$TIME_MANAGEMENT_SCORE")

printf "%b\n" "${BLUE}========================================${NC}"
printf "%b\n" "${BLUE}FINAL RESULTS${NC}"
printf "%b\n" "${BLUE}========================================${NC}"
echo ""
printf "%b\n" "Correctness:       $CORRECTNESS_SCORE/$CORRECTNESS_MAX"
printf "%b\n" "Commit Quality:    $COMMIT_QUALITY_SCORE/$COMMIT_QUALITY_MAX"
printf "%b\n" "Branch Hygiene:    $BRANCH_HYGIENE_SCORE/$BRANCH_HYGIENE_MAX"
printf "%b\n" "Time Management:   $TIME_MANAGEMENT_SCORE/$TIME_MANAGEMENT_MAX"
echo ""

REPORT+="## FINAL RESULTS\n\n"
REPORT+="Correctness:       $CORRECTNESS_SCORE/$CORRECTNESS_MAX\n"
REPORT+="Commit Quality:    $COMMIT_QUALITY_SCORE/$COMMIT_QUALITY_MAX\n"
REPORT+="Branch Hygiene:    $BRANCH_HYGIENE_SCORE/$BRANCH_HYGIENE_MAX\n"
REPORT+="Time Management:   $TIME_MANAGEMENT_SCORE/$TIME_MANAGEMENT_MAX\n\n"

print_report_footer "$TOTAL_SCORE" "$PASS_THRESHOLD"

REPORT+="============================================\n"
if [ "$TOTAL_SCORE" -ge "$PASS_THRESHOLD" ]; then
    REPORT+="TOTAL SCORE: $TOTAL_SCORE/100 (PASS)\n"
else
    REPORT+="TOTAL SCORE: $TOTAL_SCORE/100 (FAIL - threshold $PASS_THRESHOLD)\n"
fi
REPORT+="============================================\n"

# Save report to file
if [ -z "$OUTPUT_FILE" ]; then
    OUTPUT_FILE="$REPORTS_DIR/${CANDIDATE_NAME}-${GRADING_DATE}.txt"
fi

printf "%b" "$REPORT" > "$OUTPUT_FILE"
echo ""
printf "%b\n" "${GREEN}Report saved to: $OUTPUT_FILE${NC}"

# Cleanup if we cloned to temp directory
if [ "$CLEANUP_REQUIRED" = true ]; then
    rm -rf "$TEMP_DIR"
fi

# Exit with appropriate code
if [ "$TOTAL_SCORE" -ge "$PASS_THRESHOLD" ]; then
    exit 0
else
    exit 1
fi
