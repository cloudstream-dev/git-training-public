# Exercise 14: Cherry Pick

## Learning Objectives

By completing this exercise, you will:
- Use `git cherry-pick` to copy specific commits between branches
- Understand when cherry-picking is appropriate
- Handle cherry-pick conflicts
- Maintain branch independence after cherry-picking
- Know alternatives to cherry-picking

## Scenario

You're developing a new feature on a long-running feature branch. Suddenly, a critical bug is discovered in production. You've already fixed this bug in your feature branch as part of your development, but the full feature won't be ready for weeks. You need to create a hotfix branch and bring over just the bug fix commit - not the entire feature.

This is a perfect use case for cherry-picking: selectively copying one commit from your feature branch to the hotfix branch.

## Prerequisites

- Completed Tier 1 and Tier 2
- Understand commit SHAs
- Comfortable with branching and merging

## Setup

```bash
cd exercises/tier-3-advanced/14-cherry-pick
./setup.sh
```

Creates a repository with a feature branch containing a bug fix that needs to be extracted.

## Your Task

### Task 1: Identify the Bug Fix Commit

Find the specific commit that fixes the bug.

**Steps:**
1. Navigate to `exercise-work/`
2. Switch to the `feature/user-dashboard` branch
3. Use `git log --oneline` to see all commits
4. Identify the commit that fixes the authentication bug
5. Note its SHA (you'll need this)

**Success criteria:**
- You've identified the bug fix commit
- You know its SHA
- You understand it's mixed in with feature commits

### Task 2: Create Hotfix Branch

Create a branch for the production fix.

**Steps:**
1. Switch to the `main` branch
2. Create a new hotfix branch: `git switch -c hotfix/auth-timeout`
3. Verify you're on a clean production-like branch
4. Confirm the bug fix is NOT present here

**Success criteria:**
- Hotfix branch created from main
- Branch follows naming convention (hotfix/*)
- Working directory is clean
- Bug fix not yet present

### Task 3: Cherry-Pick the Bug Fix

Copy just the bug fix commit to the hotfix branch.

**Steps:**
1. While on the hotfix branch, run: `git cherry-pick <SHA>`
2. Where <SHA> is the bug fix commit from feature branch
3. If conflicts occur, resolve them
4. Verify the fix is now in the hotfix branch
5. Check that only the bug fix was copied (not feature code)

**Success criteria:**
- Cherry-pick completed successfully
- Bug fix present in hotfix branch
- Feature code NOT present in hotfix
- Commit message preserved (or updated if needed)

### Task 4: Verify Independence

Confirm branches remain independent.

**Steps:**
1. Switch back to `feature/user-dashboard`
2. Verify all commits still exist
3. Switch to `hotfix/auth-timeout`
4. Verify only the bug fix commit exists (not feature commits)
5. Use `git log --all --graph --oneline` to visualize

**Success criteria:**
- Feature branch unchanged
- Hotfix has only the needed fix
- Branches are independent
- No merge commits created

### Task 5: Understanding Cherry-Pick Use Cases

Know when to use (and not use) cherry-pick.

**Steps:**
1. Understand why cherry-pick was right here
2. Consider what would happen if you had merged instead
3. Know the limitations of cherry-picking
4. Understand alternatives (backporting, rebasing)

**Success criteria:**
- You can explain when to cherry-pick
- You know when NOT to cherry-pick
- You understand it creates duplicate commits
- You know cherry-pick trade-offs

## Verification

```bash
./verify.sh
```

Expected output:
```
✓ Repository initialized
✓ Hotfix branch exists
✓ Bug fix was cherry-picked
✓ Hotfix has minimal commits (not full feature)
✓ Feature branch unchanged
✓ Branches are independent
All checks passed! (6/6)
```

## Reflection Questions

1. **What does cherry-pick actually do?**
   - How is it different from merge?

2. **Why does cherry-pick create a new commit?**
   - What's different about the new commit's SHA?

3. **When should you cherry-pick vs merge?**
   - What are the trade-offs?

4. **What are the risks of cherry-picking?**
   - Can it cause conflicts later?

## Understanding Cherry-Pick

### What Cherry-Pick Does

```
Before:
feature:  A---B---C---D (D = bug fix)
         /
main:   E---F

After cherry-pick D to main:
feature:  A---B---C---D
         /
main:   E---F---D' (D' = copy of D, different SHA)
```

Cherry-pick creates a **copy** of commit D with a new SHA (D').

### Cherry-Pick vs Merge

**Merge:** Brings all commits from feature to main
**Cherry-pick:** Brings one specific commit

**Merge:** Creates merge commit linking histories
**Cherry-pick:** Creates independent copy

**Merge:** Appropriate for feature integration
**Cherry-pick:** Appropriate for selective backporting

### When to Use Cherry-Pick

**Good use cases:**
- Hotfixes from feature branches
- Backporting fixes to older release branches
- Applying specific commits to multiple branches
- Salvaging commits from abandoned branches

**Bad use cases:**
- Regular feature integration (use merge)
- Copying multiple related commits (use rebase or merge)
- When you'll merge later anyway (creates duplicates)

### Handling Cherry-Pick Conflicts

```bash
git cherry-pick <SHA>
# If conflicts occur:
# 1. Resolve conflicts in files
git add <resolved-files>
git cherry-pick --continue

# To abort:
git cherry-pick --abort
```

## CloudStream Conventions Reinforced

**Hotfix Workflow:**
1. Create `hotfix/*` branch from main
2. Cherry-pick or write fix
3. Test thoroughly
4. Merge to main
5. Cherry-pick or merge to other release branches if needed
6. Delete hotfix branch

**Branch Naming:**
- `hotfix/short-description` for production fixes
- Cherry-pick preserves commit message by default
- Update message if context changed

**When to Cherry-Pick at CloudStream:**
- Production hotfixes from feature branches
- Backporting to maintenance branches
- Selective commits between long-running features

**When NOT to:**
- Regular PR merges (use merge or rebase)
- Moving entire features (use merge)
- If branches will merge later (creates duplicate commits)

## Resources

- [Git Visual Guide: Cherry-Pick](../../../git-visual-guide.html#cherry-pick)
- [Official Git Docs: git-cherry-pick](https://git-scm.com/docs/git-cherry-pick)

## Need Help?

**Note:** Tier 3 exercises don't include hints. You're expected to:
- Use `git cherry-pick --help` for command reference
- Understand commit SHAs and how to find them
- Practice conflict resolution if needed
- Build professional Git workflows

This is professional-level selective branching.

## Next Steps

**Exercise 15: Complex Conflict** awaits - the final challenge with multi-file conflict resolution.

## [Continue to Exercise 15 →](../15-complex-conflict/)

---

**Pro Tip:** Cherry-picking is powerful but creates duplicate commits. At CloudStream, we primarily use it for hotfixes and backports. For regular feature work, prefer merge or rebase. The golden rule: if the branches will eventually merge anyway, cherry-pick creates technical debt.
