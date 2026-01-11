# Hints for Exercise 11: Rebase Basics

## General Approach

Rebase "replays" your commits on top of another branch. Think of it as: "Take my changes, pretend I started from the latest main instead of the old main, and apply my commits there."

Result: Linear history, clean and easy to follow.

## Common Issues

### "Rebase created lots of conflicts"

Resolve them one at a time. For each conflict:
1. Fix the conflict
2. `git add <resolved-file>`
3. `git rebase --continue`
4. Repeat until done

### "I messed up the rebase"

Abort and start over:
```bash
git rebase --abort
```

### "Commits have different hashes after rebase"

That's normal! Rebase creates new commits. Don't rebase public branches for this reason.

## Progressive Hints

### Hint 1: Understanding Rebase (Vague)

Rebase moves your branch's starting point. Instead of branching from old-main, you branch from new-main. Git replays your commits on top of the new base.

### Hint 2: The Rebase Command (More Specific)

Pattern:
1. Switch to the branch you want to rebase
2. Run `git rebase <target-branch>`
3. Your commits get replayed on top of target

For this exercise:
```bash
git switch feature/user-profile
git rebase main
```

### Hint 3: Handling Conflicts (Near-Solution)

If conflicts occur:
1. Git pauses at the conflicting commit
2. Resolve conflicts (like merge conflict)
3. Stage resolved files: `git add <file>`
4. Continue: `git rebase --continue`
5. Repeat for remaining commits

### Hint 4: Complete Solution (Almost Complete)

**Check the diverged state:**
```bash
git log --all --graph --oneline
# Shows main and feature have diverged
```

**Switch to feature branch:**
```bash
git switch feature/user-profile
```

**Rebase onto main:**
```bash
git rebase main
```

**If conflicts occur:**
```bash
# 1. Open conflicted files and resolve
# 2. Stage resolved files
git add <resolved-file>
# 3. Continue rebase
git rebase --continue
```

**Verify linear history:**
```bash
git log --graph --oneline
# Should be a straight line, not a diamond
# Feature commits on top of main commits
```

## Understanding Rebase

### What Rebase Does

**Before rebase:**
```
      A---B---C feature
     /
D---E---F---G main
```

**After rebase:**
```
D---E---F---G---A'---B'---C' feature
            ^
            main
```

- Feature commits (A, B, C) are replayed on top of G
- They become new commits (A', B', C') with new hashes
- History is now linear

### Why Commit Hashes Change

Each commit includes:
- Changes
- Author
- Timestamp
- **Parent commit hash**

When you rebase, the parent changes (from E to G), so the hash changes.

### Merge vs Rebase

**Merge:**
- Creates merge commit
- Preserves exact history
- Shows branching structure
- Safe for shared branches

**Rebase:**
- No merge commit
- Rewrites history (new commits)
- Linear, cleaner history
- Dangerous for shared branches

## Rebase Workflow at CloudStream

**Standard process:**

1. **Develop on feature branch:**
   ```bash
   git switch -c feature/new-thing
   # ... make commits ...
   ```

2. **Before creating PR, rebase onto main:**
   ```bash
   git switch feature/new-thing
   git fetch origin
   git rebase origin/main
   ```

3. **Resolve conflicts (if any)**

4. **Force push your branch:**
   ```bash
   git push -f origin feature/new-thing
   ```

5. **Create PR** - now it's based on latest main

## The Golden Rule of Rebasing

**Never rebase public/shared branches!**

✅ **Safe to rebase:**
- Your feature branch (before sharing)
- Local commits not pushed
- Your PR branch (if only you work on it)

❌ **Never rebase:**
- main branch
- develop branch
- Any branch others are using

**Why?** Rebase changes commit hashes. If others have the old commits, their repos will be confused and they'll have merge nightmares.

## Useful Rebase Commands

```bash
# Basic rebase
git rebase main

# Interactive rebase (squash, reorder, etc - Tier 3!)
git rebase -i HEAD~3

# Abort rebase if things go wrong
git rebase --abort

# Continue after resolving conflict
git rebase --continue

# Skip a commit during rebase
git rebase --skip

# See what would happen
git rebase --dry-run main
```

## Handling Conflicts During Rebase

```bash
# Start rebase
git rebase main

# If conflict:
# Auto-merging file.txt
# CONFLICT (content): Merge conflict in file.txt

# 1. Open file.txt, resolve conflict
# 2. Stage the resolved file
git add file.txt

# 3. Continue rebase
git rebase --continue

# If more conflicts, repeat
# If stuck, abort
git rebase --abort
```

## When to Rebase vs Merge

**Use Rebase:**
- Updating your feature branch with latest main
- Cleaning up local commits before pushing
- Want linear history
- Solo work on branch

**Use Merge:**
- Integrating feature into main (PR merge)
- Working with others on same branch
- Want to preserve branching history
- Already pushed commits

**CloudStream preference:**
- Rebase feature onto main before PR
- Merge PR to main (creates one merge commit)
- Result: main has clean history with clear feature boundaries

## Verification Checklist

Before running verify.sh:

- [ ] Switched to feature/user-profile
- [ ] Ran `git rebase main`
- [ ] Resolved any conflicts
- [ ] Completed rebase (not aborted)
- [ ] Verified linear history
- [ ] Feature commits on top of main commits

Check with:
```bash
git log --graph --oneline
# Should be straight line from main to feature tip
```

## Resources

- [Git Visual Guide: Merge Types](../../../git-visual-guide.html#merging)
- [Pro Git: Rebasing](https://git-scm.com/book/en/v2/Git-Branching-Rebasing)

## Key Takeaway

Rebase is a powerful tool for maintaining clean history. Use it to update your feature branch with latest main before creating PRs. This makes code review easier and keeps main's history linear.

But remember the golden rule: Never rebase shared/public branches!

**Next:** In Tier 3, you'll learn interactive rebase for squashing commits, reordering, and other advanced history manipulation.
