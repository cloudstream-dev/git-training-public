# Reference Implementations - All Exercises

This document provides complete, step-by-step solutions for all 15 exercises across all three tiers.

**⚠️ Remember:** These are reference implementations. Your solution may differ and still be correct. What matters is that verify.sh passes and you understand your approach.

---

## Table of Contents

**Tier 1: Fundamentals**
- [Exercise 01: First Repository](#exercise-01-first-repository)
- [Exercise 02: Staging Area](#exercise-02-staging-area)
- [Exercise 03: Basic Branching](#exercise-03-basic-branching)
- [Exercise 04: Simple Merge](#exercise-04-simple-merge)
- [Exercise 05: Remote Basics](#exercise-05-remote-basics)
- [Exercise 06: PR Workflow](#exercise-06-pr-workflow)

**Tier 2: Collaboration**
- [Exercise 07: Merge Conflict](#exercise-07-merge-conflict)
- [Exercise 08: Branch from Branch](#exercise-08-branch-from-branch)
- [Exercise 09: Stash Basics](#exercise-09-stash-basics)
- [Exercise 10: Undo Mistakes](#exercise-10-undo-mistakes)
- [Exercise 11: Rebase Basics](#exercise-11-rebase-basics)

**Tier 3: Advanced**
- [Exercise 12: Interactive Rebase](#exercise-12-interactive-rebase)
- [Exercise 13: Reflog Recovery](#exercise-13-reflog-recovery)
- [Exercise 14: Cherry Pick](#exercise-14-cherry-pick)
- [Exercise 15: Complex Conflict](#exercise-15-complex-conflict)

---

## Tier 1: Fundamentals

### Exercise 01: First Repository

**Objective:** Initialize repository, configure user, make commits with proper messages.

```bash
cd exercise-work

# Initialize repository
git init

# Configure user (required for commits)
git config user.name "Your Name"
git config user.email "your.email@cloudstream.dev"

# Create README
echo "# My First Git Repository" > README.md

# First commit
git add README.md
git commit -m "docs: add README"

# Create app.js
echo "console.log('Hello, Git!');" > app.js

# Second commit
git add app.js
git commit -m "feat(app): add initial application"

# Update README
echo "This is a learning project." >> README.md

# Third commit
git add README.md
git commit -m "docs: update README with description"

# Verify
git log --oneline
```

**Key points:**
- Commit messages follow `type(scope): description` format
- Each commit is atomic (one logical change)
- Files are staged before committing

**Alternative approaches:**
- Can use `git config --global` for user settings (affects all repos)
- Can combine add and commit: `git commit -am "message"` (for tracked files only)

---

### Exercise 02: Staging Area

**Objective:** Selectively stage and commit files, demonstrating staging area control.

```bash
cd exercise-work

# Check status
git status
# Shows: file1.txt, file2.txt, file3.txt modified

# Stage only file1 and file2
git add file1.txt file2.txt

# Verify what's staged
git status
# Shows: file1.txt, file2.txt staged; file3.txt not staged

# First commit
git commit -m "feat(data): update file1 and file2"

# Stage file3
git add file3.txt

# Second commit
git commit -m "feat(data): update file3"

# Verify
git log --oneline
```

**Key points:**
- Selective staging allows atomic commits
- `git status` shows staged vs unstaged changes
- Can commit subsets of modified files

**Alternative approaches:**
- Use `git add .` to stage all (but less precise)
- Use `git add -p` for partial file staging (advanced)

---

### Exercise 03: Basic Branching

**Objective:** Create feature branch, make commits, switch between branches.

```bash
cd exercise-work

# Verify starting point
git branch
# Shows: * main

# Create and switch to feature branch
git switch -c feature/user-login

# Verify branch created
git branch
# Shows: * feature/user-login, main

# Create login.js
echo "function login() { return true; }" > login.js
git add login.js
git commit -m "feat(auth): add login function"

# Add auth.js
echo "function authenticate() { return true; }" > auth.js
git add auth.js
git commit -m "feat(auth): add authentication module"

# Switch back to main
git switch main

# Verify main is unchanged (no login.js, no auth.js)
ls
# Should not show login.js or auth.js

# Switch back to feature
git switch feature/user-login

# Verify files are back
ls
# Shows: login.js, auth.js

# Verify commits
git log --oneline
```

**Key points:**
- Branch naming convention: `feature/description`
- Branches are isolated - changes don't affect other branches
- `git switch -c` creates and switches in one command

**Alternative approaches:**
- Old syntax: `git checkout -b feature/user-login`
- Create then switch: `git branch feature/user-login` then `git switch feature/user-login`

---

### Exercise 04: Simple Merge

**Objective:** Merge feature branch into main using fast-forward merge.

```bash
cd exercise-work

# Verify starting branch
git branch
# Should show feature branch exists

# Switch to main
git switch main

# Merge feature branch
git merge feature/quick-fix

# Verify fast-forward merge (no merge commit)
git log --oneline --graph
# Should show linear history

# Delete merged feature branch
git branch -d feature/quick-fix

# Verify deletion
git branch
# Should only show main

# Verify commits are in main
git log --oneline
```

**Key points:**
- Fast-forward merge when feature is ahead of main (linear)
- No merge commit created in fast-forward
- `-d` safely deletes merged branches
- `-D` force deletes (use with caution)

**Alternative approaches:**
- `git merge --no-ff feature/quick-fix` creates explicit merge commit
- Both are valid; CloudStream prefers fast-forward for simple cases

---

### Exercise 05: Remote Basics

**Objective:** Add remote, push branches, set up tracking.

```bash
cd exercise-work

# Verify remote exists (setup.sh created it)
git remote -v
# Shows: origin pointing to bare-repo

# Push main branch
git push -u origin main
# -u sets up tracking

# Create feature branch
git switch -c feature/new-feature

# Make a commit
echo "function newFeature() {}" > feature.js
git add feature.js
git commit -m "feat(feature): add new feature"

# Push feature branch with tracking
git push -u origin feature/new-feature

# Verify tracking
git branch -vv
# Shows upstream tracking for both branches

# Verify remote has branches
git ls-remote origin
```

**Key points:**
- `git remote` manages remote repositories
- `-u` flag sets up tracking (do once per branch)
- Tracking enables `git pull` and `git push` without arguments
- `origin` is conventional name for primary remote

**Alternative approaches:**
- Can push without tracking: `git push origin main`
- Must specify remote/branch each time without tracking
- Can set tracking later: `git branch -u origin/main`

---

### Exercise 06: PR Workflow

**Objective:** Prepare feature branch for pull request.

```bash
cd exercise-work

# Create feature branch (from main)
git switch -c feature/user-profile

# Make meaningful commits
echo "function getProfile() {}" > profile.js
git add profile.js
git commit -m "feat(profile): add user profile retrieval"

echo "function updateProfile() {}" >> profile.js
git add profile.js
git commit -m "feat(profile): add profile update functionality"

# Create tests
echo "// Tests for profile" > profile.test.js
git add profile.test.js
git commit -m "test(profile): add profile tests"

# Push to remote
git push -u origin feature/user-profile

# Create PR description (in practice, done on GitHub)
cat > PR_DESCRIPTION.md << 'EOF'
## Summary
Adds user profile management functionality with retrieval and update capabilities.

## Changes
- Added getProfile() function for fetching user profiles
- Added updateProfile() function for profile modifications
- Added comprehensive test coverage

## Testing
- All tests passing
- Manual testing completed

## Screenshots
N/A - Backend functionality
EOF

git add PR_DESCRIPTION.md
git commit -m "docs(pr): add pull request description"
git push

# Verify branch is ready
git log --oneline
```

**Key points:**
- Feature branch from main
- Atomic, well-described commits
- Descriptive PR description
- All changes pushed to remote

**Alternative approaches:**
- PR description typically created on GitHub, not as file
- Can use PR templates in .github directory
- Can create PR with `gh pr create` (GitHub CLI)

---

## Tier 2: Collaboration

### Exercise 07: Merge Conflict

**Objective:** Manually resolve merge conflicts.

```bash
cd exercise-work

# Starting on feature/config-update branch
git branch
# Shows: * feature/config-update

# Attempt merge with main
git merge main
# CONFLICT in config.json

# Check status
git status
# Shows: both modified: config.json

# Open config.json - will see conflict markers:
# <<<<<<< HEAD (feature branch changes)
# =======
# >>>>>>> main (main branch changes)

# Resolve by combining both changes
# Edit config.json to merge the properties from both sides:
cat > config.json << 'EOF'
{
    "version": "1.1.0",
    "port": 3000,
    "debug": true,
    "database": "postgresql",
    "logging": "verbose"
}
EOF

# Stage resolved file
git add config.json

# Verify resolution
git status
# Shows: all conflicts fixed

# Complete merge
git commit
# Default merge message is fine, or customize

# Verify merge commit exists
git log --oneline --graph
```

**Key points:**
- Conflict occurs when both branches modify same lines
- Must manually choose which changes to keep
- Can keep one side, both sides, or write new solution
- Must remove all conflict markers
- Test after resolving!

**Alternative approaches:**
- Can use merge tools: `git mergetool`
- Can accept one side entirely: `git checkout --theirs config.json`
- Can abort merge: `git merge --abort`

---

### Exercise 08: Branch from Branch

**Objective:** Create feature branches from other feature branches.

```bash
cd exercise-work

# Create first feature branch from main
git switch main
git switch -c feature/api-redesign

# Make commits on base feature
echo "function newAPI() {}" > api.js
git add api.js
git commit -m "feat(api): redesign API structure"

# Create dependent feature from current feature
git switch -c feature/api-endpoints

# Make commits on dependent feature
echo "function getUsers() {}" > endpoints.js
git add endpoints.js
git commit -m "feat(api): add user endpoints"

# Show branch structure
git log --oneline --graph --all

# Verify branches
git branch
# Shows: * feature/api-endpoints, feature/api-redesign, main

# Verify independence: switch to feature/api-redesign
git switch feature/api-redesign
ls
# Shows: api.js (but not endpoints.js)

# Switch to feature/api-endpoints
git switch feature/api-endpoints
ls
# Shows: both api.js and endpoints.js
```

**Key points:**
- Dependent feature includes commits from base feature
- Base feature remains independent
- Useful when one feature depends on unreleased work
- Merge base feature first, then dependent feature

**Alternative approaches:**
- Can create from main and cherry-pick needed commits
- Can use submodules (complex, usually overkill)
- CloudStream prefers simple branch-from-branch for dependencies

---

### Exercise 09: Stash Basics

**Objective:** Save work-in-progress temporarily to switch contexts.

```bash
cd exercise-work

# Verify uncommitted changes exist
git status
# Shows: modified files not staged

# Save changes to stash with message
git stash push -m "WIP: working on feature"

# Alternative (simpler) syntax:
git stash save "WIP: working on feature"

# Verify working directory is clean
git status
# Shows: nothing to commit, working tree clean

# List stashes
git stash list
# Shows: stash@{0}: On main: WIP: working on feature

# Switch to another branch
git switch other-branch

# Do work on other branch...
echo "urgent fix" > hotfix.js
git add hotfix.js
git commit -m "fix(urgent): critical hotfix"

# Switch back to original branch
git switch main

# Restore stashed changes
git stash pop
# Applies and removes from stash list

# Alternatively, apply without removing:
git stash apply
# Keeps in stash list for reuse

# Verify changes are back
git status
# Shows: modified files restored
```

**Key points:**
- Stash saves uncommitted changes (staged and unstaged)
- Working directory must be clean to switch branches
- `pop` removes from stash after applying
- `apply` keeps in stash
- Can have multiple stashes (stash@{0}, stash@{1}, etc.)

**Alternative approaches:**
- Can stash including untracked files: `git stash -u`
- Can stash specific files: `git stash push -m "message" file.txt`
- Can create a WIP commit instead (less elegant)

---

### Exercise 10: Undo Mistakes

**Objective:** Use amend, reset, and revert to fix commits.

```bash
cd exercise-work

# Scenario 1: Fix commit message with amend
git log --oneline
# Shows: latest commit has typo in message

git commit --amend -m "feat(auth): add authentication module"
# Rewrites last commit with new message

# Scenario 2: Uncommit last commit (keep changes)
git reset --soft HEAD~1
# Uncommits, keeps changes staged

# Or reset to unstaged:
git reset --mixed HEAD~1  # or just: git reset HEAD~1
# Uncommits, keeps changes but unstaged

# Make corrections and recommit
git add .
git commit -m "feat(auth): add authentication module with fixes"

# Scenario 3: Completely discard last commit and changes
git reset --hard HEAD~1
# ⚠️ DESTRUCTIVE - removes commit and all changes

# Scenario 4: Undo a public commit (safe for shared branches)
git revert HEAD
# Creates new commit that undoes the previous commit
# Safe because doesn't rewrite history

# Verify
git log --oneline
```

**Key points:**
- `--amend`: Fix last commit (message or content)
- `--soft`: Uncommit, keep changes staged
- `--mixed`: Uncommit, keep changes unstaged (default)
- `--hard`: Uncommit and discard changes (dangerous!)
- `revert`: Undo via new commit (safe for public commits)

**Important rules:**
- Only amend/reset local commits (not pushed)
- Use revert for public commits
- Always understand what you're undoing

**Alternative approaches:**
- Can amend and change files: stage changes then `git commit --amend --no-edit`
- Can reset to specific commit: `git reset --soft abc1234`

---

### Exercise 11: Rebase Basics

**Objective:** Rebase feature branch onto updated main for linear history.

```bash
cd exercise-work

# Switch to feature branch
git switch feature/user-profile

# View diverged history
git log --all --graph --oneline
# Shows: main and feature have diverged

# Rebase feature onto main
git rebase main

# If conflicts occur during rebase:
# 1. Resolve conflicts in files
# 2. git add <resolved-files>
# 3. git rebase --continue
# 4. Repeat until rebase complete

# Or abort if needed:
# git rebase --abort

# Verify linear history
git log --graph --oneline
# Shows: straight line, feature commits on top of main

# Verify no merge commits
git log --oneline | grep -i merge
# Should return nothing

# If pushing to remote after rebase:
git push -f origin feature/user-profile
# Force push required (rewrote history)

# Verify all files present
ls
```

**Key points:**
- Rebase replays your commits on top of target branch
- Creates linear history (no merge commits)
- Changes commit SHAs (rewrites history)
- Must force push after rebasing
- **Never rebase shared/public branches!**

**Rebase vs Merge:**
- Rebase: Linear history, cleaner, requires force push
- Merge: Preserves exact history, shows branch divergence
- CloudStream prefers: rebase before PR, merge to integrate

**Alternative approaches:**
- Can do interactive rebase: `git rebase -i main` (covered in Tier 3)
- Can merge instead: `git merge main` (creates merge commit)

---

## Tier 3: Advanced

### Exercise 12: Interactive Rebase

**Objective:** Clean up messy commit history by squashing, reordering, and editing.

```bash
cd exercise-work

# Switch to feature branch with messy commits
git switch feature/dashboard

# View messy history
git log --oneline
# Shows: 6 commits including WIP, fix typo, etc.

# Start interactive rebase from main
git rebase -i main

# Editor opens with commit list:
# pick abc1234 feat(settings): add user settings
# pick def5678 feat(dashboard): add dashboard rendering
# pick ghi9012 WIP
# pick jkl3456 fix typo
# pick mno7890 feat(config): add configuration module
# pick pqr1234 WIP add update function

# Edit to clean up:
# 1. Move config before settings (reorder)
# 2. Squash WIP commits into their features

# Modified rebase plan:
# pick mno7890 feat(config): add configuration module
# pick abc1234 feat(settings): add user settings
# squash pqr1234 WIP add update function
# pick def5678 feat(dashboard): add dashboard rendering
# squash ghi9012 WIP
# squash jkl3456 fix typo

# Save and close editor

# For each squash, editor opens for combined commit message
# Edit to create clean messages:
# "feat(settings): add user settings with update functionality"
# "feat(dashboard): add dashboard rendering and updates"

# After rebase completes, verify clean history
git log --oneline
# Should show ~3 clean commits instead of 6 messy ones

# No merge commits, no WIP commits
git log --oneline | grep -i wip
# Should return nothing
```

**Interactive rebase commands:**
- `pick`: Keep commit as-is
- `squash` (or `s`): Combine with previous, keep both messages
- `fixup` (or `f`): Combine with previous, discard this message
- `reword` (or `r`): Keep commit, change message
- `edit` (or `e`): Stop to amend commit
- `drop` (or `d`): Remove commit
- Reorder: Move lines to reorder commits

**Key points:**
- Interactive rebase is powerful history editing
- Create backup branch first: `git branch backup`
- Only rebase your own feature branches
- Force push after rebasing

**Common patterns:**
- Squash all WIP/fixup commits into features
- Reorder for logical flow
- Combine related commits
- Clean messages for PR review

---

### Exercise 13: Reflog Recovery

**Objective:** Use reflog to recover "lost" commits after hard reset.

```bash
cd exercise-work

# Verify you're on feature/analytics (reset state)
git branch
# Shows: * feature/analytics

# Check current state - work appears lost
git log --oneline
# Shows: only 2 commits

ls
# analytics.js and dashboard.js are missing

# Use reflog to see all HEAD movements
git reflog

# Output shows something like:
# abc1234 HEAD@{0}: reset: moving to main
# def5678 HEAD@{1}: commit: feat(analytics): add user action tracking
# ghi9012 HEAD@{2}: commit: feat(dashboard): add analytics integration
# jkl3456 HEAD@{3}: commit: feat(analytics): add event tracking

# Find the commit before the reset (user action tracking)
# Note the SHA or HEAD@{1}

# Method 1: Reset to recovered commit
git reset --hard HEAD@{1}
# or
git reset --hard def5678

# Verify recovery
git log --oneline
# Shows: all 5 commits restored

ls
# Shows: analytics.js, dashboard.js present

# Method 2 (safer): Create recovery branch
git branch recovery HEAD@{1}
git switch recovery

# Verify
git log --oneline
```

**Key points:**
- Reflog tracks all HEAD movements for 90 days
- Can recover commits that seem "lost"
- Only tracks commits, not uncommitted changes
- Reflog is local only (not synced to remote)

**Recovery patterns:**
- After accidental reset: `git reset --hard HEAD@{before-reset}`
- After deleted branch: `git branch recovered <SHA>`
- After bad rebase: `git reset --hard ORIG_HEAD`

**Limitations:**
- Reflog expires after 90 days
- Garbage collection can remove unreachable commits
- Only works for committed changes
- Local only (can't recover on different clone)

---

### Exercise 14: Cherry Pick

**Objective:** Selectively copy bug fix commit from feature branch to hotfix branch.

```bash
cd exercise-work

# Switch to feature branch
git switch feature/user-dashboard

# Find the bug fix commit
git log --oneline
# Look for: "fix(auth): increase session timeout to 60 minutes"

# Note the SHA (e.g., abc1234)
# Can also use: git log --oneline --grep="session timeout"

# Switch back to main
git switch main

# Create hotfix branch
git switch -c hotfix/auth-timeout

# Verify clean state (no bug fix yet)
cat auth.js
# Should show 30-minute timeout

# Cherry-pick the bug fix commit
git cherry-pick abc1234

# If conflicts occur:
# 1. Resolve conflicts
# 2. git add <resolved-files>
# 3. git cherry-pick --continue

# Verify fix is applied
cat auth.js
# Should show 60-minute timeout

# Verify only the fix was copied (not dashboard features)
ls
# Should NOT show dashboard.js or widgets.js

# Verify feature branch unchanged
git switch feature/user-dashboard
git log --oneline
# All commits still there

# Return to hotfix
git switch hotfix/auth-timeout

# Verify commit count is minimal
git log --oneline
# Should be: 2 from main + 1 cherry-picked fix

# Ready to merge to main and deploy
```

**Key points:**
- Cherry-pick creates a copy of commit (different SHA)
- Original commit remains on source branch
- Useful for hotfixes from feature branches
- Creates duplicate commits (watch for conflicts on later merge)

**When to use:**
- Production hotfixes from feature branches
- Backporting fixes to maintenance branches
- Selective commits between long-running features

**When NOT to use:**
- Regular feature integration (use merge)
- Multiple related commits (use merge or rebase)
- If branches will merge later anyway

**Alternative approaches:**
- Can cherry-pick range: `git cherry-pick abc1234..def5678`
- Can cherry-pick without commit: `git cherry-pick -n <SHA>` (review first)

---

### Exercise 15: Complex Conflict Resolution

**Objective:** Systematically resolve conflicts across 4 interconnected files.

```bash
cd exercise-work

# Verify you're on team-a/api-refactor
git branch
# Shows: * team-a/api-refactor

# Attempt merge
git merge team-b/new-features

# Git reports conflicts in multiple files:
# CONFLICT (content): Merge conflict in api.js
# CONFLICT (content): Merge conflict in config.js
# CONFLICT (content): Merge conflict in service.js
# CONFLICT (content): Merge conflict in app.js

# Check status
git status
# Shows: all 4 files in "both modified" state

# Resolution strategy: Dependency order
# 1. api.js (core) - 2. config.js - 3. service.js - 4. app.js (consumers)

# Resolve api.js (combine async/await + caching)
cat > api.js << 'EOF'
// CloudStream API Module (Refactored with caching)
async function fetchData(endpoint, options = {}) {
    console.log('Fetching from:', endpoint);
    // Check cache first
    if (cache[endpoint]) {
        console.log('Returning cached data');
        return cache[endpoint];
    }
    const response = await fetch(endpoint, options);
    const data = await response.json();
    cache[endpoint] = data;
    return data;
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

const cache = {};

function clearCache() {
    Object.keys(cache).forEach(key => delete cache[key]);
}

module.exports = { fetchData, postData, clearCache };
EOF

# Resolve config.js (async + environment)
cat > config.js << 'EOF'
// Configuration Module
const api = require('./api');

const config = {
    apiUrl: 'https://api.cloudstream.dev',
    timeout: 5000,
    environment: process.env.NODE_ENV || 'development',
    debugMode: true
};

async function loadConfig() {
    return await api.fetchData(config.apiUrl + '/config');
}

function getEnvironment() {
    return config.environment;
}

module.exports = { config, loadConfig, getEnvironment };
EOF

# Resolve service.js (async + batch operations)
cat > service.js << 'EOF'
// Service Module
const api = require('./api');
const config = require('./config').config;

async function getUserData(userId) {
    return await api.fetchData(config.apiUrl + '/users/' + userId);
}

async function saveUserData(userId, data) {
    return await api.postData(config.apiUrl + '/users/' + userId, data);
}

async function batchGetUsers(userIds) {
    return await Promise.all(userIds.map(id => getUserData(id)));
}

module.exports = { getUserData, saveUserData, batchGetUsers };
EOF

# Resolve app.js (async + multi-user)
cat > app.js << 'EOF'
// Main Application
const config = require('./config');
const service = require('./service');

async function init() {
    console.log('Initializing CloudStream App');
    console.log('Environment:', config.getEnvironment());
    await config.loadConfig();
    console.log('Config loaded');
}

async function loadUser(id) {
    return await service.getUserData(id);
}

async function loadMultipleUsers(ids) {
    return await service.batchGetUsers(ids);
}

module.exports = { init, loadUser, loadMultipleUsers };
EOF

# Stage all resolved files
git add api.js config.js service.js app.js

# Verify all conflicts resolved
git status
# Should show: all conflicts fixed but you are still merging

# Complete the merge
git commit

# Default merge message is good, or write detailed one:
# "Merge branch 'team-b/new-features' into team-a/api-refactor
#
# Resolved conflicts in 4 files:
# - api.js: Integrated async/await with caching functionality
# - config.js: Combined async pattern with environment config
# - service.js: Applied async to batch operations
# - app.js: Updated multi-user loading to use async/await
#
# All features from both teams preserved and tested."

# Verify merge complete
git log --oneline --graph

# Verify all features present
grep -q "async" api.js && echo "async/await: ✓"
grep -q "cache" api.js && echo "caching: ✓"
grep -q "environment" config.js && echo "environment: ✓"
grep -q "batch" service.js && echo "batch ops: ✓"
grep -q "loadMultipleUsers" app.js && echo "multi-user: ✓"
```

**Resolution strategy:**
1. **Understand both sides:** What did each team change and why?
2. **Resolve dependencies first:** Core modules before consumers
3. **Preserve both changes:** Use refactored structure + add new features
4. **Maintain consistency:** All files use same patterns
5. **Test thoroughly:** Ensure merged code works

**Key points:**
- Complex conflicts require systematic approach
- Resolve in dependency order (not arbitrary)
- Preserve intentional changes from both sides
- Ensure code consistency across files
- Test after resolution
- Document resolution decisions in merge commit

**When to ask for help:**
- Conflicts affect code you don't understand
- Multiple possible resolutions with different implications
- Changes affect critical/security code
- Unsure which approach is correct

---

## General Tips Across All Exercises

### Commit Message Best Practices

**Format:** `type(scope): description`

**Types:**
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation
- `style`: Formatting (no code change)
- `refactor`: Code restructuring
- `test`: Adding tests
- `chore`: Maintenance

**Examples:**
- `feat(auth): add login functionality`
- `fix(api): correct timeout handling`
- `docs(readme): update installation instructions`

### Safety Tips

1. **Before destructive operations:**
   ```bash
   git branch backup  # Create safety branch
   ```

2. **Check before committing:**
   ```bash
   git status  # What's staged?
   git diff --staged  # What will be committed?
   ```

3. **Verify after operations:**
   ```bash
   git log --oneline  # Check history
   git status  # Verify clean state
   ```

### Common Patterns

**Creating feature branch:**
```bash
git switch main
git pull
git switch -c feature/description
```

**Updating feature branch:**
```bash
git switch feature/description
git rebase main  # or git merge main
```

**Cleaning up before PR:**
```bash
git rebase -i main  # Clean history
git push -f origin feature/description
```

**Emergency abort:**
```bash
git merge --abort  # Abort merge
git rebase --abort  # Abort rebase
git cherry-pick --abort  # Abort cherry-pick
```

---

## Conclusion

These reference implementations show one correct approach to each exercise. Your solution may differ and still be correct. What matters:

- ✅ verify.sh passes
- ✅ You understand your approach
- ✅ You follow CloudStream conventions
- ✅ Your history is clean and logical
- ✅ You can explain your choices

**Remember:** Git mastery comes from understanding concepts, not memorizing commands. Use these solutions to learn, not to copy.

---

**CloudStream Software** | Building Git Expertise Through Practice

