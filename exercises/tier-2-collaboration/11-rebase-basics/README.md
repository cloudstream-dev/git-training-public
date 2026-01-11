# Exercise 11: Rebase Basics

## Learning Objectives

By completing this exercise, you will:
- Rebase a feature branch onto main
- Understand rebase vs merge differences
- Maintain linear history
- Handle rebase conflicts

## Scenario

Your feature branch is based on an old version of main. Meanwhile, main has moved forward with new commits. You need to update your feature branch to include the latest main changes. You can either merge or rebase - you'll use rebase to maintain a clean, linear history.

This is standard practice at CloudStream before merging PRs.

## Prerequisites

- Completed Tier 1 and Exercises 07-10
- Understand branching and merging
- Comfortable with conflict resolution

## Setup

```bash
cd exercises/tier-2-collaboration/11-rebase-basics
./setup.sh
```

Creates a repository with diverged main and feature branches.

## Your Task

### Task 1: Review the Diverged History

Understand that both main and feature have moved forward independently.

**Steps:**
1. Navigate to `exercise-work/`
2. Use `git log --all --graph --oneline` to visualize the branches
3. Identify where they diverged
4. Count commits on each branch since divergence

**Success criteria:**
- You can see both branches have new commits
- You understand they've diverged (not linear)
- You know which commits are unique to each branch

### Task 2: Rebase Feature onto Main

Update feature branch to include latest main commits.

**Steps:**
1. Switch to the feature branch
2. Use `git rebase main` to replay feature commits on top of main
3. Observe Git's rebase process

**Success criteria:**
- Rebase command executed
- Feature branch now includes main's commits
- Feature commits are replayed on top of main

### Task 3: Resolve Any Conflicts

Handle conflicts that arise during rebase.

**Steps:**
1. If conflicts occur, resolve them like in merge
2. Stage resolved files with `git add`
3. Continue rebase with `git rebase --continue`
4. Repeat for each conflicting commit

**Success criteria:**
- All conflicts resolved
- Rebase completed successfully
- No conflict markers remain

### Task 4: Verify Linear History

Confirm the history is now linear (no merge commits).

**Steps:**
1. Use `git log --graph --oneline` to see the history
2. Verify no merge commits exist
3. Confirm feature commits come after main commits

**Success criteria:**
- History is linear (straight line, not diamond)
- No merge commits
- Feature changes are at the top of history

### Task 5: Compare to Merge Approach

Understand how this differs from merging.

**Steps:**
1. Consider what would happen if you had merged instead
2. Understand why rebase creates cleaner history
3. Know when to rebase vs when to merge

**Success criteria:**
- You can explain rebase vs merge
- You understand the trade-offs
- You know CloudStream's preference (rebase before merging PR)

## Verification

```bash
./verify.sh
```

Expected output:
```
✓ Repository initialized
✓ Feature branch exists
✓ Rebase was performed (feature based on latest main)
✓ No merge commits exist
✓ History is linear
All checks passed! (5/5)
```

## Reflection Questions

1. **What does rebase actually do?**
   - How is it different from merge?

2. **Why does rebase change commit hashes?**
   - What does this mean for shared branches?

3. **When should you rebase vs merge?**
   - Why not always rebase?

4. **What's the "golden rule" of rebasing?**
   - Why is it dangerous to rebase public branches?

## Understanding Rebase vs Merge

### Merge (what you've done before)

```
    A---B---C feature
   /
D---E---F main

After merge:
    A---B---C---
   /            \
D---E---F--------M main
```

Creates merge commit M. History shows both branches.

### Rebase (what you're doing now)

```
    A---B---C feature
   /
D---E---F main

After rebase:
D---E---F---A'---B'---C' feature
```

Replays A, B, C on top of F. Linear history. Commits get new hashes (A', B', C').

## CloudStream Conventions Reinforced

**Before submitting PR:**
1. Rebase your feature branch onto latest main
2. Resolve any conflicts
3. Force push to your feature branch
4. Then create/update PR

**This ensures:**
- Clean, linear history
- Conflicts resolved before review
- Easy to understand changes

**Never rebase:**
- Shared branches (main, develop)
- Commits already pushed to a PR that others are reviewing
- Public history that others depend on

## Resources

- [Git Visual Guide: Merge Types](../../../git-visual-guide.html#merging)
- [Official Git Docs: git-rebase](https://git-scm.com/docs/git-rebase)

## Need Help?

- **Stuck?** Check [hints.md](hints.md)
- **Employees:** Ask your mentor about rebase workflows
- **Candidates:** Review Git Visual Guide (hints not allowed)

## Next Steps

**Congratulations!** You've completed Tier 2: Collaboration!

You now understand:
- Merge conflict resolution
- Feature branch dependencies
- Stashing for context switching
- Undoing mistakes safely
- Rebasing for linear history

**Ready for advanced techniques?**

## [Continue to Tier 3: Advanced →](../../tier-3-advanced/)

---

**Pro Tip:** At CloudStream, the standard workflow is: develop on feature branch → rebase onto main → create PR → merge to main. This keeps main's history clean and linear.
