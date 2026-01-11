#!/usr/bin/env bash
set -euo pipefail

# Exercise 02: Understanding the Staging Area
# This script creates a repository with multiple modified files

EXERCISE_DIR="exercise-work"

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

printf "%b\n" "${BLUE}========================================${NC}"
printf "%b\n" "${BLUE}Exercise 02: Understanding the Staging Area${NC}"
printf "%b\n" "${BLUE}========================================${NC}"
echo ""

# Clean previous attempts
if [ -d "$EXERCISE_DIR" ]; then
    printf "%b\n" "${YELLOW}Cleaning previous exercise attempt...${NC}"
    rm -rf "$EXERCISE_DIR"
    echo "Previous exercise directory removed."
    echo ""
fi

# Create fresh directory
echo "Creating exercise directory..."
mkdir -p "$EXERCISE_DIR"
cd "$EXERCISE_DIR"

# Initialize repository
echo "Initializing Git repository..."
git init -q
git config user.name "Exercise User"
git config user.email "exercise@cloudstream.dev"

# Create initial commit
echo "Creating initial project state..."
cat > bugfix.js << 'EOF'
function calculateTotal(items) {
    let total = 0;
    for (let item of items) {
        total += item.price;
    }
    return total;
}
EOF

cat > feature.js << 'EOF'
function getUserList() {
    return fetch('/api/users')
        .then(response => response.json());
}
EOF

cat > docs.md << 'EOF'
# Project Documentation

## Overview
This project handles user management and calculations.

## Usage
Import the required modules and use the functions.
EOF

git add .
git commit -q -m "chore(setup): initial project files"

# Make changes to all three files
echo "Making changes to files..."

# Bug fix in bugfix.js
cat > bugfix.js << 'EOF'
function calculateTotal(items) {
    let total = 0;
    for (let item of items) {
        // Fixed: Check if item and price exist to prevent errors
        if (item && typeof item.price === 'number') {
            total += item.price;
        }
    }
    return total;
}
EOF

# New feature in feature.js
cat > feature.js << 'EOF'
function getUserList() {
    return fetch('/api/users')
        .then(response => response.json());
}

function createUser(userData) {
    return fetch('/api/users', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(userData)
    }).then(response => response.json());
}
EOF

# Documentation update in docs.md
cat > docs.md << 'EOF'
# Project Documentation

## Overview
This project handles user management and calculations.

## API Functions

### getUserList()
Fetches all users from the API.

### createUser(userData)
Creates a new user with the provided data.

### calculateTotal(items)
Calculates the total price from an array of items.
Handles null/undefined items safely.

## Usage
Import the required modules and use the functions.
EOF

cd ..

# Success message
printf "%b\n" "${GREEN}========================================${NC}"
printf "%b\n" "${GREEN}Setup complete!${NC}"
printf "%b\n" "${GREEN}========================================${NC}"
echo ""
echo "Current state:"
echo "  • bugfix.js - contains a bug fix (null check)"
echo "  • feature.js - contains a new feature (createUser)"
echo "  • docs.md - contains documentation updates"
echo ""
echo "Your task:"
echo "1. Stage and commit bugfix.js separately (fix commit)"
echo "2. Stage and commit feature.js separately (feat commit)"
echo "3. Stage and commit docs.md separately (docs commit)"
echo ""
echo "Each commit should be atomic and follow CloudStream conventions."
echo ""
echo "When complete, return to this directory and run: ./verify.sh"
echo ""
