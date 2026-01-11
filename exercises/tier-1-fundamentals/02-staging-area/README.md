# Exercise 02: Understanding the Staging Area

## Learning Objectives

By completing this exercise, you will:
- Differentiate between the working directory and staging area
- Selectively stage specific changes
- Compose atomic, focused commits
- Understand Git's three-area model (working dir → staging → repository)

## Scenario

You're working on a CloudStream project and have made changes to multiple files. However, these changes address different concerns: some are bug fixes, others are new features. You need to create separate, atomic commits for each logical change rather than one large commit mixing everything together.

This mirrors real-world development where you often work on multiple things simultaneously but need to commit them separately for a clean history.

## Prerequisites

- Completed Exercise 01
- Understand [Git's Three Areas](../../../git-visual-guide.html#three-areas) from the visual guide
- Basic familiarity with git add and git commit

## Setup

Run the setup script to create your exercise environment:

```bash
cd exercises/tier-1-fundamentals/02-staging-area
./setup.sh
```

This will create a repository with three modified files, each representing different types of changes.

## Your Task

### Task 1: Review the Current State

Examine the modified files and understand what changes have been made.

**Steps:**
1. Navigate to `exercise-work/`
2. Run `git status` to see which files are modified
3. Use `git diff` to see the specific changes in each file

**Success criteria:**
- You can identify which files are modified
- You understand what changes were made to each file

### Task 2: Stage Only the Bug Fixes

Create a commit containing only the bug fix changes, not the feature changes.

**Steps:**
1. Stage `bugfix.js` (contains a bug fix)
2. Do NOT stage `feature.js` or `docs.md` yet
3. Create a commit with an appropriate message

**Success criteria:**
- Only `bugfix.js` is staged
- Commit created with message format: `fix(scope): description`
- `feature.js` and `docs.md` remain modified but unstaged

### Task 3: Stage and Commit the Feature

Create a separate commit for the new feature.

**Steps:**
1. Stage `feature.js` (contains a new feature)
2. Do NOT stage `docs.md` yet
3. Create a commit with an appropriate message

**Success criteria:**
- Only `feature.js` is staged
- Commit created with message format: `feat(scope): description`
- `docs.md` remains modified but unstaged

### Task 4: Stage and Commit the Documentation

Create a third commit for the documentation changes.

**Steps:**
1. Stage `docs.md` (contains documentation updates)
2. Create a commit with an appropriate message

**Success criteria:**
- `docs.md` is staged and committed
- Commit message format: `docs(scope): description`
- Working directory is now clean (no modified files)

### Task 5: Verify Your History

Check that you have three separate, atomic commits.

**Steps:**
1. Run `git log --oneline` to see your commit history
2. Verify you have exactly 3 new commits (plus the initial commit from setup)
3. Verify each commit contains only the changes it should

**Success criteria:**
- At least 4 total commits (1 initial + 3 new)
- Each new commit is atomic (one logical change)
- Commit messages clearly describe each change
- Working directory is clean (`git status` shows nothing to commit)

## Verification

Return to this directory and run:

```bash
./verify.sh
```

Expected output:
```
✓ Repository initialized
✓ Exactly 3 new commits since setup
✓ First commit is a fix (bugfix.js)
✓ Second commit is a feature (feature.js)
✓ Third commit is docs (docs.md)
✓ Working directory is clean
All checks passed! (6/6)
```

## Reflection Questions

1. **Why separate commits instead of one large commit?**
   - How does this help with code review?
   - What about reverting changes if needed?

2. **What is the staging area's purpose?**
   - Why not commit directly from the working directory?
   - How does staging help compose better commits?

3. **In real work, what kinds of changes should be in separate commits?**
   - Bug fixes vs features?
   - Different features?
   - Code vs documentation?

4. **What if you accidentally stage the wrong file?**
   - How would you unstage it? (Hint: `git status` tells you!)

## CloudStream Conventions Reinforced

This exercise reinforces commit message types:

- **fix:** Bug fixes (bugfix.js)
- **feat:** New features (feature.js)
- **docs:** Documentation only (docs.md)

Each commit should be atomic - one logical change that can stand alone.

## Resources

- [Git Visual Guide: Three Areas](../../../git-visual-guide.html#three-areas)
- [Official Git Docs: git-add](https://git-scm.com/docs/git-add)
- [Official Git Docs: git-diff](https://git-scm.com/docs/git-diff)
- [Official Git Docs: git-status](https://git-scm.com/docs/git-status)

## Need Help?

- **Stuck?** Check [hints.md](hints.md) for guidance
- **Employees:** Ask your mentor about atomic commits
- **Candidates:** Review Git Visual Guide (hints not allowed)

## Next Exercise

**[Exercise 03: Basic Branching →](../03-basic-branching/)**

---

**Pro Tip:** The staging area is one of Git's most powerful features. Master it now, and you'll write cleaner, more professional commit histories throughout your career.
