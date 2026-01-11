#!/usr/bin/env bash
set -euo pipefail

EXERCISE_DIR="exercise-work"
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

printf "%b\n" "${BLUE}========================================${NC}"
printf "%b\n" "${BLUE}Exercise 15: Complex Conflict Resolution${NC}"
printf "%b\n" "${BLUE}========================================${NC}"
echo ""

if [ -d "$EXERCISE_DIR" ]; then
    printf "%b\n" "${YELLOW}Cleaning previous exercise attempt...${NC}"
    rm -rf "$EXERCISE_DIR"
    echo ""
fi

echo "Creating exercise directory..."
mkdir -p "$EXERCISE_DIR"
cd "$EXERCISE_DIR"

echo "Initializing Git repository..."
git init -q -b main
git config user.name "Exercise User"
git config user.email "exercise@cloudstream.dev"

echo "Creating initial codebase..."
cat > api.js << 'EOF'
// CloudStream API Module
function fetchData(endpoint) {
    console.log('Fetching from:', endpoint);
    return fetch(endpoint).then(r => r.json());
}

function postData(endpoint, data) {
    console.log('Posting to:', endpoint);
    return fetch(endpoint, { method: 'POST', body: JSON.stringify(data) });
}

module.exports = { fetchData, postData };
EOF

cat > config.js << 'EOF'
// Configuration Module
const api = require('./api');

const config = {
    apiUrl: 'https://api.cloudstream.dev',
    timeout: 5000
};

function loadConfig() {
    return api.fetchData(config.apiUrl + '/config');
}

module.exports = { config, loadConfig };
EOF

cat > service.js << 'EOF'
// Service Module
const api = require('./api');
const config = require('./config').config;

function getUserData(userId) {
    return api.fetchData(config.apiUrl + '/users/' + userId);
}

function saveUserData(userId, data) {
    return api.postData(config.apiUrl + '/users/' + userId, data);
}

module.exports = { getUserData, saveUserData };
EOF

cat > app.js << 'EOF'
// Main Application
const config = require('./config');
const service = require('./service');

function init() {
    console.log('Initializing CloudStream App');
    config.loadConfig().then(() => {
        console.log('Config loaded');
    });
}

function loadUser(id) {
    return service.getUserData(id);
}

module.exports = { init, loadUser };
EOF

git add .
git commit -q -m "feat: initial codebase with API, config, service, and app"

echo "Creating Team A branch (API refactoring)..."
git switch -q -c team-a/api-refactor

# Team A refactors the API to use async/await
cat > api.js << 'EOF'
// CloudStream API Module (Refactored)
// Team A: Refactored to use async/await pattern

async function fetchData(endpoint, options = {}) {
    console.log('Fetching from:', endpoint);
    const response = await fetch(endpoint, options);
    return await response.json();
}

async function postData(endpoint, data, options = {}) {
    console.log('Posting to:', endpoint);
    const response = await fetch(endpoint, {
        ...options,
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(data)
    });
    return await response.json();
}

module.exports = { fetchData, postData };
EOF

cat > config.js << 'EOF'
// Configuration Module
// Team A: Updated to async/await
const api = require('./api');

const config = {
    apiUrl: 'https://api.cloudstream.dev',
    timeout: 5000
};

async function loadConfig() {
    return await api.fetchData(config.apiUrl + '/config');
}

module.exports = { config, loadConfig };
EOF

cat > service.js << 'EOF'
// Service Module
// Team A: Updated to async/await
const api = require('./api');
const config = require('./config').config;

async function getUserData(userId) {
    return await api.fetchData(config.apiUrl + '/users/' + userId);
}

async function saveUserData(userId, data) {
    return await api.postData(config.apiUrl + '/users/' + userId, data);
}

module.exports = { getUserData, saveUserData };
EOF

cat > app.js << 'EOF'
// Main Application
// Team A: Updated to async/await
const config = require('./config');
const service = require('./service');

async function init() {
    console.log('Initializing CloudStream App');
    await config.loadConfig();
    console.log('Config loaded');
}

async function loadUser(id) {
    return await service.getUserData(id);
}

module.exports = { init, loadUser };
EOF

git add .
git commit -q -m "refactor(api): migrate to async/await pattern

Updated all API calls to use modern async/await syntax.
Updated all consuming modules to match new API pattern."

echo "Creating Team B branch (new features)..."
git switch -q main
git switch -q -c team-b/new-features

# Team B adds new features using the old API
cat > api.js << 'EOF'
// CloudStream API Module
// Team B: Added caching functionality
function fetchData(endpoint) {
    console.log('Fetching from:', endpoint);
    // Check cache first
    if (cache[endpoint]) {
        console.log('Returning cached data');
        return Promise.resolve(cache[endpoint]);
    }
    return fetch(endpoint).then(r => r.json());
}

function postData(endpoint, data) {
    console.log('Posting to:', endpoint);
    return fetch(endpoint, { method: 'POST', body: JSON.stringify(data) });
}

const cache = {};

function clearCache() {
    Object.keys(cache).forEach(key => delete cache[key]);
}

module.exports = { fetchData, postData, clearCache };
EOF

cat > config.js << 'EOF'
// Configuration Module
// Team B: Added environment-specific configs
const api = require('./api');

const config = {
    apiUrl: 'https://api.cloudstream.dev',
    timeout: 5000,
    environment: process.env.NODE_ENV || 'development',
    debugMode: true
};

function loadConfig() {
    return api.fetchData(config.apiUrl + '/config');
}

function getEnvironment() {
    return config.environment;
}

module.exports = { config, loadConfig, getEnvironment };
EOF

cat > service.js << 'EOF'
// Service Module
// Team B: Added batch operations
const api = require('./api');
const config = require('./config').config;

function getUserData(userId) {
    return api.fetchData(config.apiUrl + '/users/' + userId);
}

function saveUserData(userId, data) {
    return api.postData(config.apiUrl + '/users/' + userId, data);
}

function batchGetUsers(userIds) {
    return Promise.all(userIds.map(id => getUserData(id)));
}

module.exports = { getUserData, saveUserData, batchGetUsers };
EOF

cat > app.js << 'EOF'
// Main Application
// Team B: Added user loading features
const config = require('./config');
const service = require('./service');

function init() {
    console.log('Initializing CloudStream App');
    console.log('Environment:', config.getEnvironment());
    config.loadConfig().then(() => {
        console.log('Config loaded');
    });
}

function loadUser(id) {
    return service.getUserData(id);
}

function loadMultipleUsers(ids) {
    return service.batchGetUsers(ids);
}

module.exports = { init, loadUser, loadMultipleUsers };
EOF

git add .
git commit -q -m "feat: add caching, environment config, and batch operations

- Added API response caching
- Added environment-specific configuration
- Added batch user loading
- Added multi-user support to app"

echo "Switching back to Team A branch for merge..."
git switch -q team-a/api-refactor

cd ..

printf "%b\n" "${RED}========================================${NC}"
printf "%b\n" "${RED}Setup complete - Complex conflicts await!${NC}"
printf "%b\n" "${RED}========================================${NC}"
echo ""
echo "Repository state:"
echo "  • team-a/api-refactor: Refactored to async/await"
echo "  • team-b/new-features: Added caching and batch operations"
echo ""
printf "%b\n" "${YELLOW}Conflicts will occur in 4 files:${NC}"
echo "  1. api.js - Core API (refactored vs caching)"
echo "  2. config.js - Config (async vs environment)"
echo "  3. service.js - Service (async vs batch)"
echo "  4. app.js - Application (async vs multi-user)"
echo ""
echo "Your task:"
echo "1. Attempt merge: git merge team-b/new-features"
echo "2. Identify all conflicted files: git status"
echo "3. Resolve systematically (api.js first, then consumers)"
echo "4. Strategy: Keep async/await + add new features"
echo "5. Stage and complete merge"
echo ""
echo "Resolution strategy:"
echo "  • Use Team A's async/await pattern (better practice)"
echo "  • Add Team B's caching feature (useful)"
echo "  • Add Team B's environment config (needed)"
echo "  • Add Team B's batch operations (good feature)"
echo "  • Update all new features to use async/await"
echo ""
echo "When complete, run: ./verify.sh"
echo ""
