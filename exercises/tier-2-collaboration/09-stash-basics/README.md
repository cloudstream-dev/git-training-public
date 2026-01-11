# Exercise 09: Stash Basics

## Learning Objectives

By completing this exercise, you will:
- Save uncommitted work temporarily with stash
- Switch contexts without losing changes
- Apply stashed changes to different branches
- Understand when and why to use stash

## Scenario

You're halfway through implementing a feature when urgent bug fix request comes in. You can't commit your half-finished work (it would break things), but you need to switch branches immediately. You'll use `git stash` to temporarily save your work, fix the bug, then return to your feature.

This happens frequently at CloudStream during interruptions and context switches.

## Prerequisites

- Completed Tier 1 and Exercises 07-08
- Understand working directory vs staging area
- Comfortable with branches

## Setup

```bash
cd exercises/tier-2-collaboration/09-stash-basics
./setup.sh
```

Creates a repository with uncommitted changes in progress.

## Your Task

### Task 1: Review Uncommitted Changes

See what work is currently in progress.

**Steps:**
1. Navigate to `exercise-work/`
2. Run `git status` to see modified files
3. View the changes with `git diff`
4. Understand you have work-in-progress that isn't ready to commit

**Success criteria:**
- You can see modified files (not committed)
- You understand the changes aren't ready for a commit
- You know switching branches would lose these changes

### Task 2: Stash the Changes

Save your uncommitted work temporarily.

**Steps:**
1. Use `git stash` or `git stash push -m "message"` to stash changes
2. Verify the stash was created
3. Check that your working directory is now clean

**Success criteria:**
- Changes are stashed
- `git status` shows clean working directory
- Stash list shows your saved work

### Task 3: Work on Something Else

Switch to a different branch and work on it.

**Steps:**
1. Create or switch to a `bugfix/urgent-fix` branch
2. Make a quick fix (create/modify a file)
3. Commit the fix
4. Verify the bug fix is complete

**Success criteria:**
- On bugfix/urgent-fix branch
- Made a commit with the fix
- Original feature work is still safely stashed

### Task 4: Return and Apply Stash

Go back to your feature work and restore the stashed changes.

**Steps:**
1. Switch back to the branch where you were working (or create feature branch)
2. Apply the stash with `git stash pop` or `git stash apply`
3. Verify your uncommitted changes are back
4. Check that the stash was removed (if using pop)

**Success criteria:**
- Back on original/feature branch
- Uncommitted changes restored
- Can continue working where you left off
- Stash list is empty (if using pop)

### Task 5: Complete the Feature

Finish the work and commit it properly.

**Steps:**
1. Complete the feature implementation
2. Stage and commit the changes
3. Verify working directory is clean

**Success criteria:**
- Feature work committed properly
- Working directory clean
- No stashes remaining

## Verification

```bash
./verify.sh
```

Expected output:
```
✓ Repository initialized
✓ Bugfix branch exists with commit
✓ Feature work completed and committed
✓ No uncommitted changes remain
✓ No stashes in stash list
All checks passed! (5/5)
```

## Reflection Questions

1. **When should you use stash?**
   - Vs committing work-in-progress?

2. **What's the difference between `git stash pop` and `git stash apply`?**
   - When would you use each?

3. **Can you have multiple stashes?**
   - How do you manage them?

4. **What happens to stashed changes if you never apply them?**
   - Do they get lost?

## Understanding Stash

**What is stash?**
- Temporary storage for uncommitted changes
- Works like a stack (last in, first out)
- Independent of branches

**Common stash commands:**
```bash
git stash                    # Stash changes
git stash push -m "message"  # Stash with description
git stash list               # See all stashes
git stash pop                # Apply and remove latest stash
git stash apply              # Apply but keep stash
git stash drop               # Delete a stash
```

## CloudStream Conventions Reinforced

At CloudStream, use stash when:
- Interrupted by urgent work
- Need to switch contexts quickly
- Pulling latest changes with uncommitted work
- Experimenting but want to save current state

Don't use stash as:
- Long-term storage (commit instead)
- Way to avoid proper commits
- Replacement for branches

## Resources

- [Git Visual Guide: Three Areas](../../../git-visual-guide.html#three-areas)
- [Official Git Docs: git-stash](https://git-scm.com/docs/git-stash)

## Need Help?

- **Stuck?** Check [hints.md](hints.md)
- **Employees:** Ask your mentor about stash workflows
- **Candidates:** Review Git Visual Guide (hints not allowed)

## Next Exercise

**[Exercise 10: Undo Mistakes →](../10-undo-mistakes/)**

---

**Pro Tip:** Use `git stash push -m "description"` instead of plain `git stash` - the description helps you remember what you stashed when looking at `git stash list` later.
