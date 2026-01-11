#!/usr/bin/env bash
# CloudStream Git Training - Batch Grading Script
# Grade multiple candidate submissions from a list

set -uo pipefail

# Get the script's directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Usage information
usage() {
    echo "Usage: $0 <submissions-file> [options]"
    echo ""
    echo "The submissions file should contain one GitHub URL or local path per line."
    echo ""
    echo "Options:"
    echo "  -h, --help              Show this help message"
    echo "  -t, --threshold N       Set pass threshold for all (default: 70)"
    echo "  -s, --summary FILE      Save summary report to file"
    echo ""
    echo "Example submissions file:"
    echo "  https://github.com/candidate1/git-training-submission"
    echo "  https://github.com/candidate2/git-training-submission"
    echo "  /path/to/local/candidate3"
    echo ""
    exit 1
}

# Parse arguments
if [ $# -eq 0 ]; then
    usage
fi

SUBMISSIONS_FILE="$1"
shift

PASS_THRESHOLD=70
SUMMARY_FILE=""

while [ $# -gt 0 ]; do
    case "$1" in
        -h|--help)
            usage
            ;;
        -t|--threshold)
            PASS_THRESHOLD="$2"
            shift 2
            ;;
        -s|--summary)
            SUMMARY_FILE="$2"
            shift 2
            ;;
        *)
            printf "%b\n" "${RED}Unknown option: $1${NC}"
            usage
            ;;
    esac
done

# Verify submissions file exists
if [ ! -f "$SUBMISSIONS_FILE" ]; then
    printf "%b\n" "${RED}Error: Submissions file not found: $SUBMISSIONS_FILE${NC}"
    exit 1
fi

# Count submissions
TOTAL_SUBMISSIONS=$(grep -v "^#" "$SUBMISSIONS_FILE" | grep -v "^$" | wc -l | tr -d ' ')

if [ "$TOTAL_SUBMISSIONS" -eq 0 ]; then
    printf "%b\n" "${RED}Error: No submissions found in file${NC}"
    exit 1
fi

printf "%b\n" "${BLUE}========================================${NC}"
printf "%b\n" "${BLUE}CloudStream Git Training - Batch Grading${NC}"
printf "%b\n" "${BLUE}========================================${NC}"
echo ""
printf "%b\n" "Submissions file: $SUBMISSIONS_FILE"
printf "%b\n" "Total submissions: $TOTAL_SUBMISSIONS"
printf "%b\n" "Pass threshold: $PASS_THRESHOLD"
echo ""

# Initialize counters
PASSED=0
FAILED=0
ERRORS=0
CURRENT=0

# Initialize summary
SUMMARY=""
SUMMARY+="============================================\n"
SUMMARY+="BATCH GRADING SUMMARY\n"
SUMMARY+="Date: $(date +"%Y-%m-%d %H:%M:%S")\n"
SUMMARY+="Total Submissions: $TOTAL_SUBMISSIONS\n"
SUMMARY+="Pass Threshold: $PASS_THRESHOLD\n"
SUMMARY+="============================================\n\n"

# Process each submission
while IFS= read -r submission; do
    # Skip comments and empty lines
    if [[ "$submission" =~ ^# ]] || [ -z "$submission" ]; then
        continue
    fi

    CURRENT=$((CURRENT + 1))

    printf "%b\n" "${BLUE}----------------------------------------${NC}"
    printf "%b\n" "${BLUE}Processing $CURRENT/$TOTAL_SUBMISSIONS: $submission${NC}"
    printf "%b\n" "${BLUE}----------------------------------------${NC}"

    # Run grading script
    if bash "$SCRIPT_DIR/grade-submission.sh" "$submission" -t "$PASS_THRESHOLD"; then
        PASSED=$((PASSED + 1))
        SUMMARY+="✅ PASS: $submission\n"
        printf "%b\n" "${GREEN}✅ PASSED${NC}"
    else
        # Check if it was a grading error or just a fail
        if [ $? -eq 1 ]; then
            FAILED=$((FAILED + 1))
            SUMMARY+="❌ FAIL: $submission\n"
            printf "%b\n" "${RED}❌ FAILED${NC}"
        else
            ERRORS=$((ERRORS + 1))
            SUMMARY+="⚠️  ERROR: $submission\n"
            printf "%b\n" "${YELLOW}⚠️  ERROR PROCESSING${NC}"
        fi
    fi

    echo ""
done < "$SUBMISSIONS_FILE"

# Print final summary
printf "%b\n" "${BLUE}========================================${NC}"
printf "%b\n" "${BLUE}BATCH GRADING COMPLETE${NC}"
printf "%b\n" "${BLUE}========================================${NC}"
echo ""
printf "%b\n" "Total Processed: $TOTAL_SUBMISSIONS"
printf "%b\n" "${GREEN}Passed: $PASSED${NC}"
printf "%b\n" "${RED}Failed: $FAILED${NC}"
if [ "$ERRORS" -gt 0 ]; then
    printf "%b\n" "${YELLOW}Errors: $ERRORS${NC}"
fi
echo ""

PASS_RATE=0
if [ "$TOTAL_SUBMISSIONS" -gt 0 ]; then
    PASS_RATE=$(awk "BEGIN {printf \"%.1f\", ($PASSED / $TOTAL_SUBMISSIONS) * 100}")
fi

printf "%b\n" "Pass Rate: $PASS_RATE%"
echo ""

SUMMARY+="\n============================================\n"
SUMMARY+="BATCH GRADING RESULTS\n"
SUMMARY+="============================================\n\n"
SUMMARY+="Total Processed: $TOTAL_SUBMISSIONS\n"
SUMMARY+="Passed: $PASSED\n"
SUMMARY+="Failed: $FAILED\n"
SUMMARY+="Errors: $ERRORS\n"
SUMMARY+="Pass Rate: $PASS_RATE%\n"

# Save summary if requested
if [ -n "$SUMMARY_FILE" ]; then
    printf "%b" "$SUMMARY" > "$SUMMARY_FILE"
    printf "%b\n" "${GREEN}Summary saved to: $SUMMARY_FILE${NC}"
else
    # Save to default location
    DEFAULT_SUMMARY="$SCRIPT_DIR/../reports/batch-summary-$(date +"%Y-%m-%d-%H%M%S").txt"
    printf "%b" "$SUMMARY" > "$DEFAULT_SUMMARY"
    printf "%b\n" "${GREEN}Summary saved to: $DEFAULT_SUMMARY${NC}"
fi

# Exit with appropriate code
if [ "$FAILED" -eq 0 ] && [ "$ERRORS" -eq 0 ]; then
    exit 0
else
    exit 1
fi
