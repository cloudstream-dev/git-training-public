# Exercise 08: Branch from Branch

## Learning Objectives

By completing this exercise, you will:
- Create feature branches from other feature branches
- Manage branch dependencies
- Understand parent-child branch relationships
- Maintain independent work streams

## Scenario

You're building a user dashboard feature, but it requires authentication to be completed first. The authentication feature isn't merged to main yet, but you need to start building the dashboard now. You'll create your dashboard branch from the authentication branch, establishing a dependency chain.

This is common at CloudStream when features build on unreleased work.

## Prerequisites

- Completed Tier 1 and Exercise 07
- Understand branching and merging
- Comfortable with branch creation

## Setup

```bash
cd exercises/tier-2-collaboration/08-branch-from-branch
./setup.sh
```

Creates a repository with main and an in-progress authentication feature.

## Your Task

### Task 1: Review the Current State

Understand the existing branch structure.

**Steps:**
1. Navigate to `exercise-work/`
2. List all branches
3. Switch to `feature/authentication` and review its changes
4. Understand that this branch isn't merged to main yet

**Success criteria:**
- You can see main and feature/authentication branches
- You understand authentication is in progress (not merged)
- You know you need authentication for the dashboard feature

### Task 2: Create Dashboard Branch from Authentication

Create a new feature branch from the authentication branch (not from main).

**Steps:**
1. Ensure you're on `feature/authentication`
2. Create a new branch `feature/user-dashboard` from here
3. Verify the new branch includes authentication changes

**Success criteria:**
- feature/user-dashboard branch exists
- Branch was created from feature/authentication (not main)
- Dashboard branch includes authentication commits

### Task 3: Develop Dashboard Feature

Add dashboard functionality on the new branch.

**Steps:**
1. Create a `dashboard.js` file with dashboard rendering code
2. Commit this change with proper message
3. Create a `dashboard.css` file with styling
4. Commit this change

**Success criteria:**
- Two new commits on feature/user-dashboard
- Commits follow CloudStream format
- Files contain meaningful content

### Task 4: Verify Branch Independence

Confirm that main doesn't have these changes.

**Steps:**
1. Switch to main branch
2. Verify neither authentication nor dashboard files exist
3. Switch back to feature/user-dashboard
4. Verify all files exist there

**Success criteria:**
- Main branch clean (no auth or dashboard files)
- feature/authentication has auth files only
- feature/user-dashboard has both auth and dashboard files

### Task 5: Understand the Dependency Chain

Visualize the branch relationships.

**Steps:**
1. Use `git log --all --graph --oneline` to see the structure
2. Identify the branching points
3. Understand the dependency: dashboard → auth → main

**Success criteria:**
- You can explain the branch hierarchy
- You understand feature/user-dashboard depends on feature/authentication
- You know feature/authentication depends on main

## Verification

```bash
./verify.sh
```

Expected output:
```
✓ Repository initialized
✓ feature/authentication exists
✓ feature/user-dashboard exists
✓ Dashboard branch has dashboard files
✓ Dashboard branch includes auth changes
✓ Main branch unchanged
✓ Proper branch hierarchy
All checks passed! (7/7)
```

## Reflection Questions

1. **Why branch from feature instead of main?**
   - What if you branched from main instead?

2. **What happens when authentication merges to main?**
   - Does dashboard automatically get those changes?
   - What would you need to do?

3. **What are the risks of branch dependencies?**
   - If authentication changes, how does it affect dashboard?

4. **When would you use this pattern?**
   - Real-world scenarios at CloudStream?

## CloudStream Conventions Reinforced

**Branch naming still follows convention:**
- Both branches use `feature/` prefix
- Descriptive names (authentication, user-dashboard)
- Even though dashboard depends on auth, both are independent features

**Dependency management:**
- Communicate with the auth developer
- Coordinate merge timing
- Rebase dashboard onto auth if auth changes

## Resources

- [Git Visual Guide: Branch Pointers](../../../git-visual-guide.html#branches)
- [Official Git Docs: git-branch](https://git-scm.com/docs/git-branch)

## Need Help?

- **Stuck?** Check [hints.md](hints.md)
- **Employees:** Ask your mentor about managing feature dependencies
- **Candidates:** Review Git Visual Guide (hints not allowed)

## Next Exercise

**[Exercise 09: Stash Basics →](../09-stash-basics/)**

---

**Pro Tip:** When features depend on each other, communication is key. Let the other developer know you've branched from their work, and coordinate on when to merge to avoid conflicts.
