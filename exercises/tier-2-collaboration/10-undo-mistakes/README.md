# Exercise 10: Undo Mistakes

## Learning Objectives

By completing this exercise, you will:
- Amend commit messages and content
- Use reset to undo commits safely
- Understand revert for published commits
- Know when to use each undo technique

## Scenario

You've made several mistakes: a typo in a commit message, committed the wrong files, and need to undo a commit that was already pushed. You'll learn the different Git tools for correcting mistakes depending on the situation.

Mistakes happen at CloudStream - knowing how to fix them safely is essential.

## Prerequisites

- Completed Tier 1 and Exercises 07-09
- Understand commits and history
- Comfortable with staging area

## Setup

```bash
cd exercises/tier-2-collaboration/10-undo-mistakes
./setup.sh
```

Creates a repository with several mistakes that need correction.

## Your Task

### Task 1: Amend the Last Commit Message

Fix a typo in the most recent commit message.

**Steps:**
1. Navigate to `exercise-work/`
2. Check the last commit message with `git log`
3. Notice the typo: "feat(auth): add autentication" (should be "authentication")
4. Use `git commit --amend` to fix the message

**Success criteria:**
- Last commit message corrected
- Commit hash changed (amendment creates new commit)
- No other commits affected

### Task 2: Unstage Files with Reset

You accidentally staged files that shouldn't be committed.

**Steps:**
1. Check `git status` - some files are staged
2. Unstage them using `git reset HEAD <file>` or `git restore --staged <file>`
3. Verify files are unstaged but changes remain

**Success criteria:**
- Files unstaged (not in staging area)
- Changes still in working directory
- Nothing lost

### Task 3: Uncommit with Reset --soft

Remove the last commit but keep the changes staged.

**Steps:**
1. Use `git reset --soft HEAD~1` to uncommit
2. Verify changes are still staged
3. Understand this is safe for local-only commits

**Success criteria:**
- Last commit removed from history
- Changes still staged (ready to recommit)
- Can create better commit

### Task 4: Discard Changes with Reset --hard

Completely remove uncommitted changes (use carefully!).

**Steps:**
1. Make some test changes to a file
2. Use `git reset --hard HEAD` to discard them
3. Verify changes are gone

**Success criteria:**
- Working directory clean
- Uncommitted changes discarded
- Understand this is destructive

### Task 5: Revert a Published Commit

Undo a commit that was already pushed (can't use reset).

**Steps:**
1. Identify a commit that needs to be undone
2. Use `git revert <commit-hash>` to create a new commit that undoes it
3. Understand revert is safe for public history

**Success criteria:**
- New revert commit created
- Original commit still in history
- Net effect: change is undone
- Safe for pushed commits

## Verification

```bash
./verify.sh
```

Expected output:
```
✓ Repository initialized
✓ Commit message was corrected
✓ Reset operations performed correctly
✓ Revert commit exists
✓ Working directory is clean
All checks passed! (5/5)
```

## Reflection Questions

1. **What's the difference between reset and revert?**
   - When would you use each?

2. **Why can't you use reset --hard on pushed commits?**
   - What problems would this cause for teammates?

3. **What's the difference between --soft, --mixed, and --hard reset?**
   - Which is safest?

4. **When should you amend vs create a new commit?**
   - What's the rule about public commits?

## Understanding Reset vs Revert

### Reset (for local commits only)

**`git reset --soft HEAD~1`**
- Uncommits, keeps changes staged
- Safe, reversible

**`git reset --mixed HEAD~1`** (default)
- Uncommits, unstages changes
- Changes remain in working directory

**`git reset --hard HEAD~1`**
- Uncommits, discards all changes
- DESTRUCTIVE - use carefully!

### Revert (for pushed commits)

**`git revert <commit>`**
- Creates new commit that undoes changes
- Doesn't rewrite history
- Safe for public commits

## CloudStream Conventions Reinforced

**Golden Rule:** Never rewrite public history!

If commit is pushed:
- ❌ Don't use reset --hard
- ✅ Use revert instead

If commit is local only:
- ✅ Reset is fine
- ✅ Amend is fine
- ✅ Rebase is fine

## Resources

- [Git Visual Guide: Three Areas](../../../git-visual-guide.html#three-areas)
- [Official Git Docs: git-reset](https://git-scm.com/docs/git-reset)
- [Official Git Docs: git-revert](https://git-scm.com/docs/git-revert)

## Need Help?

- **Stuck?** Check [hints.md](hints.md)
- **Employees:** Ask your mentor about undo strategies
- **Candidates:** Review Git Visual Guide (hints not allowed)

## Next Exercise

**[Exercise 11: Rebase Basics →](../11-rebase-basics/)**

---

**Pro Tip:** Before using reset --hard, make sure you really want to discard those changes permanently. There's no undo for --hard reset (well, reflog can save you, but why take the risk?).
