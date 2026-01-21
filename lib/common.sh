#!/usr/bin/env bash
# CloudStream Git Training - Common Library
# Shared utilities for all exercise scripts
# Version: 2.0

# Strict error handling (caller can override)
set -uo pipefail

# =============================================================================
# COLOR DEFINITIONS
# =============================================================================

# ANSI color codes for terminal output
GREEN=''
RED=''
YELLOW=''
BLUE=''
NC=''  # No Color

# Initialize color codes
# Call this function at the start of your script to enable colors
setup_colors() {
    GREEN='\033[0;32m'
    RED='\033[0;31m'
    YELLOW='\033[1;33m'
    BLUE='\033[0;34m'
    NC='\033[0m'
}

# Disable colors (for plain text output or accessibility)
disable_colors() {
    GREEN=''
    RED=''
    YELLOW=''
    BLUE=''
    NC=''
}

# =============================================================================
# CHECK TRACKING VARIABLES
# =============================================================================

# Global counters for check results
# Initialize these in your script if using the check() function
CHECKS_PASSED=0
CHECKS_TOTAL=0

# Reset check counters
reset_checks() {
    CHECKS_PASSED=0
    CHECKS_TOTAL=0
}

# =============================================================================
# CHECK FUNCTION
# =============================================================================

# Perform a check and track the result
# Usage: check "Description of what is being checked" "0" (for pass) or "1" (for fail)
# Returns: 0 if check passed, 1 if check failed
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

# =============================================================================
# ERROR HANDLING
# =============================================================================

# Print error message and exit
# Usage: error_exit "Error message" [exit_code]
error_exit() {
    local message="$1"
    local exit_code="${2:-1}"

    printf "%b\n" "${RED}Error: $message${NC}" >&2
    exit "$exit_code"
}

# Print warning message (does not exit)
# Usage: warn "Warning message"
warn() {
    local message="$1"
    printf "%b\n" "${YELLOW}Warning: $message${NC}" >&2
}

# Print info message
# Usage: info "Info message"
info() {
    local message="$1"
    printf "%b\n" "${BLUE}$message${NC}"
}

# =============================================================================
# DIRECTORY VALIDATION
# =============================================================================

# Validate that exercise directory exists
# Usage: validate_exercise_dir "exercise-work"
# Returns: 0 if valid, exits with error if not
validate_exercise_dir() {
    local dir="$1"
    local script_name="${2:-setup.sh}"

    if [ ! -d "$dir" ]; then
        printf "%b\n" "${RED}Error: Exercise directory '$dir' not found.${NC}" >&2
        echo "Run './$script_name' first to create the exercise environment." >&2
        exit 1
    fi

    return 0
}

# Safely validate directory path before deletion
# Usage: validate_safe_delete "exercise-work"
# Returns: 0 if safe to delete, 1 if not
validate_safe_delete() {
    local dir="$1"

    # Check if directory is empty/undefined
    if [ -z "$dir" ]; then
        error_exit "Directory path is empty or undefined" 1
    fi

    # Check if path is a dangerous location
    if [ "$dir" = "." ] || [ "$dir" = ".." ] || [ "$dir" = "/" ] || [ "$dir" = "$HOME" ]; then
        error_exit "Refusing to delete dangerous path: $dir" 1
    fi

    # Check if path is expected exercise directory pattern
    if [[ ! "$dir" =~ ^exercise-work$ ]] && [[ ! "$dir" =~ ^[a-zA-Z0-9_-]+/exercise-work$ ]]; then
        error_exit "Directory path does not match expected exercise pattern: $dir" 1
    fi

    return 0
}

# =============================================================================
# OUTPUT FORMATTING
# =============================================================================

# Print section header
# Usage: print_section_header "Exercise 01: Your First Git Repository"
print_section_header() {
    local title="$1"
    echo ""
    echo "========================================="
    printf "%b\n" "${BLUE}$title${NC}"
    echo "========================================="
    echo ""
}

# Print subsection header
# Usage: print_subsection "Verifying Setup"
print_subsection() {
    local title="$1"
    echo ""
    printf "%b\n" "${BLUE}$title${NC}"
    echo ""
}

# Print success summary
# Usage: print_success_summary 7 7 (checks_passed, checks_total)
print_success_summary() {
    local checks_passed="$1"
    local checks_total="$2"

    echo ""
    echo "========================================="
    printf "%b\n" "${GREEN}All checks passed! ($checks_passed/$checks_total)${NC}"
    echo "========================================="
    echo ""
}

# Print failure summary
# Usage: print_failure_summary 5 7 (checks_passed, checks_total)
print_failure_summary() {
    local checks_passed="$1"
    local checks_total="$2"

    echo ""
    echo "========================================="
    printf "%b\n" "${RED}Some checks failed. ($checks_passed/$checks_total passed)${NC}"
    echo "========================================="
    echo ""
}

# Print hint message
# Usage: print_hint "Try running 'git init' in the exercise directory"
print_hint() {
    local message="$1"
    printf "%b\n" "  ${YELLOW}$message${NC}"
}

# =============================================================================
# GIT UTILITIES
# =============================================================================

# Check if current directory is a git repository
# Usage: is_git_repo
# Returns: 0 if git repo, 1 if not
is_git_repo() {
    git rev-parse --git-dir > /dev/null 2>&1
    return $?
}

# Get commit count safely
# Usage: commit_count=$(get_commit_count)
# Returns: Number of commits or 0 if error
get_commit_count() {
    local count
    if count=$(git rev-list --count HEAD 2>&1); then
        echo "$count"
    else
        echo "0"
    fi
}

# Check if a branch exists
# Usage: branch_exists "feature/dashboard"
# Returns: 0 if exists, 1 if not
branch_exists() {
    local branch="$1"
    git show-ref --verify --quiet "refs/heads/$branch"
    return $?
}

# Check if working directory is clean
# Usage: is_working_dir_clean
# Returns: 0 if clean, 1 if dirty
is_working_dir_clean() {
    [ -z "$(git status --porcelain 2>/dev/null)" ]
    return $?
}

# =============================================================================
# CLOUDSTREAM CONVENTION VALIDATORS
# =============================================================================

# Check if a commit message follows CloudStream conventions
# Usage: is_valid_commit_message "feat(auth): add user login"
# Returns: 0 if valid, 1 if invalid
is_valid_commit_message() {
    local message="$1"
    # Check format: type(scope): description or type: description
    # Allows spaces, capitals, numbers, hyphens in scope
    # Requires at least 3 characters in description
    echo "$message" | grep -Eq "^(feat|fix|docs|style|refactor|test|chore)(\([a-zA-Z0-9 -]+\))?: .{3,}"
    return $?
}

# Check if a branch name follows CloudStream conventions
# Usage: is_valid_branch_name "feature/user-auth"
# Returns: 0 if valid, 1 if invalid
is_valid_branch_name() {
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

# =============================================================================
# SETUP HELPERS
# =============================================================================

# Setup trap for cleanup on exit
# Usage: setup_cleanup_trap "cleanup_function_name"
setup_cleanup_trap() {
    local cleanup_function="$1"
    trap "$cleanup_function" EXIT INT TERM
}

# Common cleanup function for temporary directories
# Usage: cleanup_temp_dirs "$TEMP_DIR"
cleanup_temp_dirs() {
    local temp_dir="$1"
    if [ -n "${temp_dir:-}" ] && [ -d "$temp_dir" ]; then
        rm -rf "$temp_dir" 2>/dev/null || true
    fi
}

# =============================================================================
# INITIALIZATION
# =============================================================================

# Auto-setup colors when sourced (can be disabled by calling disable_colors)
setup_colors

# Export functions for use in subshells if needed
export -f check 2>/dev/null || true
export -f error_exit 2>/dev/null || true
export -f warn 2>/dev/null || true
export -f info 2>/dev/null || true
