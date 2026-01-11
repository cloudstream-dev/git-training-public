# Exercise 12: Interactive Rebase

## Learning Objectives

By completing this exercise, you will:
- Use interactive rebase to clean up commit history
- Squash multiple commits into one
- Reorder commits for logical flow
- Edit commit messages during rebase
- Understand when to use interactive rebase

## Scenario

You've been working on a feature branch for several days. Your commit history is messy - you have multiple "WIP" commits, typos in commit messages, and commits are in an illogical order. Before submitting your PR, you need to clean up the history to make it easy for reviewers to understand your changes.

This is a common CloudStream practice: messy development history gets cleaned into logical, reviewable commits before PR submission.

## Prerequisites

- Completed Tier 1 and Tier 2
- Comfortable with rebasing
- Understand commit history and SHAs

## Setup

```bash
cd exercises/tier-3-advanced/12-interactive-rebase
./setup.sh
```

Creates a feature branch with 5 messy commits that need cleanup.

## Your Task

### Task 1: Review the Messy History

Examine the current commit history and identify problems.

**Steps:**
1. Navigate to `exercise-work/`
2. Switch to the feature branch
3. Use `git log --oneline` to see all commits
4. Identify commits that should be combined
5. Identify commits in wrong order

**Success criteria:**
- You understand which commits are messy
- You have a plan for cleaning them up
- You know the desired end state

### Task 2: Start Interactive Rebase

Begin the interactive rebase process.

**Steps:**
1. Start interactive rebase from main: `git rebase -i main`
2. Your editor will open with the commit list
3. Don't edit yet - understand the interface
4. Note the commands available (pick, squash, reword, edit)

**Success criteria:**
- Interactive rebase editor opened
- You understand the rebase interface
- You know which commands to use

### Task 3: Squash Related Commits

Combine commits that belong together.

**Steps:**
1. In the rebase editor, find commits that should be combined
2. Change `pick` to `squash` (or `s`) for commits to combine
3. Keep the first commit as `pick`, squash later ones into it
4. Save and close the editor
5. Edit the combined commit message when prompted

**Success criteria:**
- Related commits are squashed together
- Combined commit has a clear, descriptive message
- No "WIP" or "fix typo" commits remain

### Task 4: Reorder Commits

Put commits in logical order.

**Steps:**
1. If commits are in wrong order, reorder lines in the editor
2. Ensure logical flow (setup before usage, config before features)
3. Save and close
4. Resolve any conflicts that arise from reordering

**Success criteria:**
- Commits are in logical order
- Each commit builds on previous ones
- History tells a clear story

### Task 5: Verify Clean History

Confirm the history is now clean and logical.

**Steps:**
1. Use `git log --oneline` to see the cleaned history
2. Verify commit count reduced (5 original → ~3 clean commits)
3. Check that commit messages are descriptive
4. Ensure no messy commits remain

**Success criteria:**
- History is clean and logical
- All commits have proper messages
- Ready for PR submission
- Feature branch still has all changes

## Verification

```bash
./verify.sh
```

Expected output:
```
✓ Repository initialized
✓ Feature branch exists
✓ Commits were squashed (fewer commits than original)
✓ No WIP or temporary commits remain
✓ Commits are in logical order
✓ Feature code is intact
All checks passed! (6/6)
```

## Reflection Questions

1. **When should you use interactive rebase?**
   - What makes history "messy"?

2. **What's the difference between squash and fixup?**
   - When would you use each?

3. **Why reorder commits?**
   - How does order affect reviewability?

4. **What are the risks of interactive rebase?**
   - When is it dangerous?

## Understanding Interactive Rebase

### Common Commands

**`pick`** - Keep commit as-is
**`squash`** - Combine with previous commit, keep both messages
**`fixup`** - Combine with previous, discard this message
**`reword`** - Keep commit, edit message
**`edit`** - Stop to amend commit
**`drop`** - Remove commit entirely

### Example

```
Original history:
- feat: add user profile page
- WIP
- fix typo
- feat: add settings page
- fix: correct settings bug

After interactive rebase:
- feat(profile): add user profile page
- feat(settings): add settings page with bug fix
```

## CloudStream Conventions Reinforced

**Before submitting PR:**
1. Review your commit history
2. Use interactive rebase to clean it up:
   - Squash WIP/fix commits into features
   - Reorder for logical flow
   - Ensure descriptive messages
3. Force push to your feature branch
4. Then request review

**Golden Rules:**
- Only interactive rebase your own feature branches
- Never interactive rebase shared/public branches
- Never rebase commits others are building on
- Always force push after interactive rebase

## Resources

- [Git Visual Guide: Rebasing](../../../git-visual-guide.html#rebasing)
- [Official Git Docs: git-rebase](https://git-scm.com/docs/git-rebase)

## Need Help?

**Note:** Tier 3 exercises don't include hints. You're expected to:
- Use `git rebase -i --help` for command reference
- Review the Git Visual Guide
- Experiment and learn from mistakes
- Ask mentors (employees only)

This is professional-level Git work.

## Next Steps

**Exercise 13: Reflog Recovery** awaits - learn to recover "lost" commits.

## [Continue to Exercise 13 →](../13-reflog-recovery/)

---

**Pro Tip:** Interactive rebase is powerful but destructive. Always work on a copy of your branch first (`git branch backup`) until you're comfortable with the process. At CloudStream, we expect clean, logical commit history in all PRs.
