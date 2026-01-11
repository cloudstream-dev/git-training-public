# Exercise 04: Simple Merge

## Learning Objectives

By completing this exercise, you will:
- Perform a fast-forward merge
- Understand when fast-forward merges occur
- Clean up merged branches
- Maintain linear history

## Scenario

You've completed work on a feature branch and it's ready to integrate back into main. Since no one else has modified main while you worked, Git can perform a simple "fast-forward" merge - just moving the main pointer forward to include your commits.

This is the simplest merge scenario and very common when working solo or on small teams.

## Prerequisites

- Completed Exercise 03
- Understand [Merge Types](../../../git-visual-guide.html#merging) from the visual guide
- Know how to create and switch branches

## Setup

```bash
cd exercises/tier-1-fundamentals/04-simple-merge
./setup.sh
```

Creates a repository with main and a completed feature branch.

## Your Task

### Task 1: Review the Branch Structure

Understand the current state before merging.

**Steps:**
1. Navigate to `exercise-work/`
2. Run `git log --all --graph --oneline` to see both branches
3. Identify that feature/user-profile is ahead of main

**Success criteria:**
- You can see main has 2 commits
- feature/user-profile has 4 commits (same 2 + 2 new)
- You understand the branches have not diverged

### Task 2: Switch to Main Branch

Prepare to merge by switching to the target branch.

**Steps:**
1. Switch to the main branch
2. Verify you're on main

**Success criteria:**
- Current branch is main
- Profile files do not exist here (they're only on feature branch)

### Task 3: Merge the Feature Branch

Perform a fast-forward merge.

**Steps:**
1. Merge feature/user-profile into main
2. Observe that Git performs a "fast-forward" merge
3. Verify the merge succeeded

**Success criteria:**
- Merge completes successfully
- Git reports "Fast-forward" in the output
- Main now has 4 commits (same as feature branch)
- Profile files now exist on main

### Task 4: Verify Linear History

Confirm the merge created a linear history (no merge commit).

**Steps:**
1. Run `git log --oneline`
2. Count the commits
3. Look for a merge commit (there shouldn't be one)

**Success criteria:**
- Exactly 4 commits visible
- No commit message containing "Merge"
- History is linear (no branching in the graph)

### Task 5: Clean Up the Feature Branch

Delete the merged feature branch.

**Steps:**
1. Delete the feature/user-profile branch
2. Verify it's gone

**Success criteria:**
- feature/user-profile branch no longer exists
- Only main branch remains
- All commits are preserved

## Verification

```bash
./verify.sh
```

Expected output:
```
✓ Repository initialized
✓ Main branch has 4 commits
✓ No merge commit exists (fast-forward)
✓ Profile files exist on main
✓ feature/user-profile branch deleted
✓ Only main branch remains
All checks passed! (6/6)
```

## Reflection Questions

1. **What is a fast-forward merge?**
   - Why is it called "fast-forward"?

2. **When can Git perform a fast-forward merge?**
   - What conditions must be true?

3. **Why delete the feature branch after merging?**
   - Are the commits lost?

4. **What's the difference between a fast-forward merge and a three-way merge?**
   - You'll learn about three-way merges in Exercise 07

## CloudStream Conventions Reinforced

After merging features to main:
- Delete the feature branch (keeps repo clean)
- Verify tests still pass
- Tag releases if appropriate

## Resources

- [Git Visual Guide: Merge Types](../../../git-visual-guide.html#merging)
- [Official Git Docs: git-merge](https://git-scm.com/docs/git-merge)
- [Official Git Docs: git-branch (deleting)](https://git-scm.com/docs/git-branch#Documentation/git-branch.txt--d)

## Need Help?

- **Stuck?** Check [hints.md](hints.md)
- **Employees:** Ask your mentor about merge strategies
- **Candidates:** Review Git Visual Guide (hints not allowed)

## Next Exercise

**[Exercise 05: Remote Basics →](../05-remote-basics/)**

---

**Pro Tip:** Fast-forward merges keep history clean and linear. When possible, they're preferred over three-way merges at CloudStream. You'll learn when three-way merges are necessary in Tier 2.
