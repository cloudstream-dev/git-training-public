# Exercise 13: Reflog Recovery

## Learning Objectives

By completing this exercise, you will:
- Understand the Git reflog and how it tracks HEAD movement
- Recover commits after destructive operations
- Use reflog to find "lost" commit SHAs
- Restore branches that were deleted or reset
- Build confidence to experiment without fear of data loss

## Scenario

You're cleaning up your local branches and accidentally run `git reset --hard` to the wrong commit, losing several hours of work. The commits are no longer in your branch history. A teammate tells you about the reflog - Git's safety net that tracks every HEAD movement. You'll use it to recover your "lost" commits.

This is a critical CloudStream skill: developers who understand reflog can recover from mistakes that seem catastrophic.

## Prerequisites

- Completed Tier 1 and Tier 2
- Understand reset and its modes
- Comfortable with commit SHAs

## Setup

```bash
cd exercises/tier-3-advanced/13-reflog-recovery
./setup.sh
```

Creates a repository where work has been "lost" via hard reset.

## Your Task

### Task 1: Confirm the Loss

Verify that commits appear to be lost.

**Steps:**
1. Navigate to `exercise-work/`
2. Check `git log --oneline` - only 2 commits visible
3. Notice that `feature.js` doesn't exist
4. The feature work is "gone"

**Success criteria:**
- You can see only 2 commits in log
- Recent feature work is not visible
- You understand the situation

### Task 2: Examine the Reflog

Use reflog to see all HEAD movements.

**Steps:**
1. Run `git reflog` to see the full history
2. Look for entries showing the reset operation
3. Identify commits that existed before the reset
4. Find the SHA of the commit you want to recover
5. Notice that Git keeps everything for 90 days by default

**Success criteria:**
- You can read the reflog output
- You've identified the "lost" commit SHA
- You understand what each reflog entry represents

### Task 3: Recover the Lost Commit

Restore the branch to include the lost commits.

**Steps:**
1. Find the commit SHA from reflog (before the reset)
2. Reset the branch to that commit: `git reset --hard <SHA>`
3. Check `git log` - commits should be back
4. Verify `feature.js` exists again

**Success criteria:**
- Branch restored to pre-reset state
- All commits visible in log
- Files restored
- Work recovered

### Task 4: Create a Recovery Branch

Practice the safer recovery method.

**Steps:**
1. Create a new branch from the recovered commit
2. Use: `git branch recovery <SHA>` or `git switch -c recovery <SHA>`
3. Switch to the recovery branch
4. Verify all work is there
5. Understand this is safer than resetting

**Success criteria:**
- Recovery branch created
- All commits present on recovery branch
- Original branch state preserved as backup
- You know both recovery methods

### Task 5: Understanding Reflog Retention

Learn about reflog expiration and safety.

**Steps:**
1. Run `git reflog expire --help` to see expiration options
2. Understand the default 90-day retention
3. Know that garbage collection can remove unreachable commits
4. Understand why timely recovery matters

**Success criteria:**
- You know reflog keeps data for 90 days
- You understand garbage collection
- You know to act quickly when recovering
- You're confident experimenting, knowing reflog exists

## Verification

```bash
./verify.sh
```

Expected output:
```
✓ Repository initialized
✓ Lost commits were recovered
✓ All feature files exist
✓ Recovery branch created
✓ Feature work is intact
All checks passed! (5/5)
```

## Reflection Questions

1. **What is the reflog?**
   - How is it different from `git log`?

2. **What operations does reflog track?**
   - Does it track file changes?

3. **When would reflog NOT help?**
   - What are its limitations?

4. **How does this change your approach to Git?**
   - Does knowing about reflog make you more confident?

## Understanding Reflog

### What Reflog Tracks

The reflog (reference log) tracks every time HEAD moves:
- Commits
- Checkouts
- Resets
- Rebases
- Merges
- Amends

### Reflog vs Log

**`git log`**: Shows commit history of current branch
**`git reflog`**: Shows history of HEAD movements

```bash
# Log shows linear history
git log --oneline
abc1234 feat: add feature
def5678 Initial commit

# Reflog shows all movements
git reflog
abc1234 HEAD@{0}: reset: moving to abc1234
def5678 HEAD@{1}: reset: moving to HEAD~2
xyz9012 HEAD@{2}: commit: add feature <-- "Lost" commit!
```

### Common Recovery Scenarios

**Accidental hard reset:**
```bash
git reflog
git reset --hard HEAD@{2}  # Go back to before the reset
```

**Deleted branch:**
```bash
git reflog
git branch recovered-branch <SHA>
```

**Rebase gone wrong:**
```bash
git reflog
git reset --hard HEAD@{5}  # Before rebase started
```

## CloudStream Conventions Reinforced

**Experimentation Safety:**
- Reflog provides a 90-day safety net
- Feel free to experiment with Git commands
- Most "mistakes" are recoverable
- Still be thoughtful - reflog doesn't save uncommitted changes

**Best Practices:**
- Commit frequently (only commits can be recovered)
- Act quickly if you need to recover
- Create backup branches before risky operations
- Use `git branch backup` before experimental rebases

**When to Use Reflog:**
- Recovering from accidental reset
- Finding lost commits after rebase
- Recovering deleted branches
- Undoing amend operations
- Any "oh no, where did it go?" moment

## Resources

- [Git Visual Guide: Reflog](../../../git-visual-guide.html#reflog)
- [Official Git Docs: git-reflog](https://git-scm.com/docs/git-reflog)

## Need Help?

**Note:** Tier 3 exercises don't include hints. You're expected to:
- Use `git reflog --help` for command reference
- Experiment with the reflog output
- Practice recovery techniques
- Build confidence through experience

This is professional-level recovery work.

## Next Steps

**Exercise 14: Cherry Pick** awaits - learn to selectively copy commits between branches.

## [Continue to Exercise 14 →](../14-cherry-pick/)

---

**Pro Tip:** The reflog is Git's safety net. At CloudStream, we encourage experimentation because we know reflog can save you. But remember: reflog only tracks commits, so commit your work frequently. Uncommitted changes can't be recovered!
