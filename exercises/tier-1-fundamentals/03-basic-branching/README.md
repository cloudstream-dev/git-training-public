# Exercise 03: Basic Branching

## Learning Objectives

By completing this exercise, you will:
- Create feature branches following CloudStream naming conventions
- Switch between branches safely
- Understand branches as pointers to commits
- Keep work isolated on separate branches

## Scenario

You're working at CloudStream on the main branch when you receive a request to develop a new user login feature. Rather than developing directly on main (which could break the stable code), you'll create a feature branch, develop there, and keep main untouched.

This is standard practice: main stays stable while development happens on feature branches.

## Prerequisites

- Completed Exercise 01 and 02
- Understand [Branch Pointers](../../../git-visual-guide.html#branches) from the visual guide
- Basic familiarity with git branch and git checkout/switch

## Setup

```bash
cd exercises/tier-1-fundamentals/03-basic-branching
./setup.sh
```

This creates a repository with a stable main branch containing 2 commits.

## Your Task

### Task 1: Create a Feature Branch

Create a new branch for the user login feature following CloudStream conventions.

**Steps:**
1. Navigate to `exercise-work/`
2. Verify you're on the main branch
3. Create a new branch named `feature/user-login`

**Success criteria:**
- Branch name follows CloudStream convention: `feature/description`
- Branch exists (check with `git branch`)
- You're still on main branch (haven't switched yet)

### Task 2: Switch to the Feature Branch

Switch to your newly created feature branch.

**Steps:**
1. Switch to the `feature/user-login` branch
2. Verify you're now on that branch

**Success criteria:**
- Current branch is `feature/user-login` (check with `git branch` or `git status`)
- Working directory is clean

### Task 3: Develop the Login Feature

Make commits on the feature branch to develop the login functionality.

**Steps:**
1. Create a file named `login.js` with a login function
2. Commit this change with an appropriate message
3. Create a file named `auth.js` with authentication helpers
4. Commit this change with an appropriate message

**Success criteria:**
- `login.js` exists with content
- `auth.js` exists with content
- Two new commits on `feature/user-login` branch
- Both commits follow CloudStream message format
- Main branch still has only the original 2 commits

### Task 4: Verify Branch Isolation

Confirm that main branch is unaffected by your feature work.

**Steps:**
1. Switch back to the main branch
2. List files in the directory
3. Verify that `login.js` and `auth.js` do NOT exist here
4. Switch back to `feature/user-login`
5. Verify the files DO exist here

**Success criteria:**
- On main: login.js and auth.js do not exist
- On feature/user-login: both files exist
- You understand that branches maintain separate states

### Task 5: Review the Branch Structure

Visualize your branch structure.

**Steps:**
1. Use `git log --all --graph --oneline` to see both branches
2. Identify where branches diverged
3. Count commits on each branch

**Success criteria:**
- Main has 2 commits (from setup)
- feature/user-login has 4 commits (2 from setup + 2 new)
- You can explain how branches work

## Verification

```bash
./verify.sh
```

Expected output:
```
✓ Repository initialized
✓ Branch 'feature/user-login' exists
✓ Branch name follows conventions
✓ Feature branch has 2 new commits
✓ login.js exists on feature branch
✓ auth.js exists on feature branch
✓ Main branch unchanged (2 commits)
✓ Currently on feature branch
All checks passed! (8/8)
```

## Reflection Questions

1. **What is a branch in Git?**
   - Is it a copy of files, or something else?

2. **Why develop on a feature branch instead of main?**
   - What risks does this avoid?

3. **What happens to files when you switch branches?**
   - Where do they go? Are they deleted?

4. **When would you use these branch prefixes?**
   - `feature/` vs `bugfix/` vs `hotfix/`

## CloudStream Conventions Reinforced

**Branch naming:**
- `feature/description` - New features (like feature/user-login)
- `bugfix/description` - Bug fixes
- `hotfix/description` - Urgent production fixes

Use lowercase with hyphens, descriptive but concise.

## Resources

- [Git Visual Guide: Branch Pointers](../../../git-visual-guide.html#branches)
- [Official Git Docs: git-branch](https://git-scm.com/docs/git-branch)
- [Official Git Docs: git-switch](https://git-scm.com/docs/git-switch)
- [Official Git Docs: git-checkout](https://git-scm.com/docs/git-checkout)

## Need Help?

- **Stuck?** Check [hints.md](hints.md)
- **Employees:** Ask your mentor about branching strategies
- **Candidates:** Review Git Visual Guide (hints not allowed)

## Next Exercise

**[Exercise 04: Simple Merge →](../04-simple-merge/)**

---

**Pro Tip:** Modern Git has `git switch` for changing branches and `git switch -c` for creating new branches. It's clearer than `git checkout` which has multiple purposes.
