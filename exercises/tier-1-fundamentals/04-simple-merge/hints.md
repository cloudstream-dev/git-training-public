# Hints for Exercise 04: Simple Merge

## General Approach

A fast-forward merge happens when the target branch (main) hasn't changed since the feature branch was created. Git simply moves the main pointer forward to the feature branch's latest commit.

```
Before:      main    feature
             |       |
    A -- B   +       C -- D

After:       main, feature
                     |
    A -- B -- C -- D
```

## Common Issues

### "Git says 'Already up to date'"

You're probably on the feature branch trying to merge main. Switch to main first, then merge the feature branch into main.

### "I see a merge commit, but I shouldn't"

Fast-forward only happens when the target branch hasn't advanced. If you accidentally committed to main, Git will create a three-way merge instead.

### "I can't delete the branch"

Make sure you've switched off the branch first. You can't delete the branch you're currently on.

## Progressive Hints

### Hint 1: Understanding Fast-Forward (Vague)

A merge brings changes from one branch into another. When merging, you should be ON the branch you want to merge INTO. So to merge feature into main, be on main.

### Hint 2: The Merge Command (More Specific)

First, switch to main branch. Then use `git merge <branch-name>` to merge another branch into your current branch.

The syntax: `git merge feature/user-profile`

### Hint 3: Deleting Branches (Near-Solution)

After merging, the feature branch is no longer needed. The commits are now part of main.

Delete with: `git branch -d <branch-name>`

The `-d` flag is "safe delete" - it won't delete unmerged work.

### Hint 4: Complete Workflow (Almost Complete)

**Check current state:**
```bash
git log --all --graph --oneline
# Shows main with 2 commits, feature with 4
```

**Switch to main:**
```bash
git switch main
```

**Merge feature branch:**
```bash
git merge feature/user-profile
# Should say "Fast-forward"
```

**Verify:**
```bash
git log --oneline
# Should show 4 commits, no "Merge" commit
ls
# Should show profile.js and profile-update.js
```

**Delete feature branch:**
```bash
git branch -d feature/user-profile
```

**Verify cleanup:**
```bash
git branch
# Should only show main
```

## Understanding Fast-Forward vs Three-Way Merge

### Fast-Forward (this exercise)

Happens when:
- Target branch (main) hasn't changed
- Feature branch is simply "ahead" of main
- No conflicts possible

Result:
- Main pointer moves forward
- No merge commit created
- Linear history

### Three-Way Merge (Exercise 07)

Happens when:
- Both branches have new commits
- Branches have "diverged"
- Git must combine changes

Result:
- Merge commit created
- Two parent commits
- Non-linear history

## Useful Commands

```bash
# Visualize branches
git log --all --graph --oneline

# See which branch you're on
git branch
git status

# Merge branch into current branch
git merge <branch-name>

# Delete merged branch
git branch -d <branch-name>

# Force delete unmerged branch (dangerous!)
git branch -D <branch-name>

# List all branches
git branch -a
```

## Why Delete Feature Branches?

**Commits are not lost** - they're now part of main.

**Reasons to delete:**
- Keeps repository clean
- Avoids confusion ("is this still in progress?")
- Shows what's merged vs what's not
- Standard practice in professional teams

**The commits remain** in main's history. The branch name was just a pointer.

## Verification Checklist

Before running verify.sh:

- [ ] Switched to main branch
- [ ] Merged feature/user-profile
- [ ] Saw "Fast-forward" in merge output
- [ ] Deleted feature/user-profile branch
- [ ] Only main branch exists now
- [ ] All 4 commits are in main
- [ ] No merge commit exists

## Resources

- [Git Visual Guide: Merge Types](../../../git-visual-guide.html#merging)
- [Pro Git: Basic Merging](https://git-scm.com/book/en/v2/Git-Branching-Basic-Branching-and-Merging)

## Key Takeaway

Fast-forward merges are simple and clean. They're only possible when the target branch hasn't changed. This is common when:
- Working solo
- Short-lived feature branches
- Frequent integration to main

In Tier 2, you'll learn about three-way merges for when branches have diverged.
