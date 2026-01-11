# Exercise 07: Resolving Merge Conflicts

## Learning Objectives

By completing this exercise, you will:
- Recognize and understand merge conflicts
- Interpret conflict markers
- Resolve conflicts by combining changes
- Complete three-way merges successfully

## Scenario

You and a teammate have both modified the same file in different ways. When you try to merge your feature branch into main, Git can't automatically combine the changes - you have a conflict. You'll need to manually resolve it by deciding how to integrate both sets of changes.

This is a common real-world scenario at CloudStream when multiple developers work on related code.

## Prerequisites

- Completed Tier 1
- Understand [Merge Types](../../../git-visual-guide.html#merging) from the visual guide
- Understand [Conflict Resolution](../../../git-visual-guide.html#conflicts)

## Setup

```bash
cd exercises/tier-2-collaboration/07-merge-conflict
./setup.sh
```

Creates a repository with conflicting changes in main and a feature branch.

## Your Task

### Task 1: Attempt the Merge

Try to merge the feature branch and observe the conflict.

**Steps:**
1. Navigate to `exercise-work/`
2. Ensure you're on the main branch
3. Attempt to merge `feature/update-config`
4. Observe Git's conflict message

**Success criteria:**
- Merge fails with conflict message
- Git tells you which file has conflicts
- You understand why the merge can't auto-complete

### Task 2: Examine the Conflict

Open the conflicted file and understand the conflict markers.

**Steps:**
1. Open `config.json` in your text editor
2. Locate the conflict markers: `<<<<<<<`, `=======`, `>>>>>>>`
3. Identify what each section represents

**Success criteria:**
- You can explain what's between `<<<<<<< HEAD` and `=======`
- You can explain what's between `=======` and `>>>>>>> feature`
- You understand these are YOUR changes vs THEIR changes

### Task 3: Resolve the Conflict

Manually edit the file to combine both sets of changes appropriately.

**Steps:**
1. Decide how to integrate both changes
2. Edit the file to include the best parts of both versions
3. Remove ALL conflict markers (`<<<<<<<`, `=======`, `>>>>>>>`)
4. Ensure the result is valid JSON

**Success criteria:**
- File contains merged content from both branches
- No conflict markers remain
- File is syntactically correct (valid JSON)
- Changes from both branches are preserved

### Task 4: Complete the Merge

Stage the resolved file and complete the merge commit.

**Steps:**
1. Stage the resolved file: `git add config.json`
2. Complete the merge: `git commit` (without -m, to use default merge message)
3. Verify the merge succeeded

**Success criteria:**
- Merge commit created
- Commit has two parent commits (three-way merge)
- Both branches' changes are in main
- Working directory is clean

### Task 5: Verify the Result

Confirm the merge completed successfully.

**Steps:**
1. Check git log to see the merge commit
2. Verify the file contains both sets of changes
3. Ensure no conflicts remain

**Success criteria:**
- `git log` shows a merge commit
- File has content from both branches
- No conflict markers anywhere
- Repository is in clean state

## Verification

```bash
./verify.sh
```

Expected output:
```
✓ Repository initialized
✓ Merge commit exists
✓ No conflict markers in any files
✓ config.json contains changes from both branches
✓ Working directory is clean
All checks passed! (5/5)
```

## Reflection Questions

1. **What causes merge conflicts?**
   - When do they occur vs when does Git merge automatically?

2. **What do the conflict markers mean?**
   - HEAD vs branch name

3. **How did you decide which changes to keep?**
   - Sometimes you keep one, sometimes both, sometimes neither

4. **Why did Git need your help?**
   - What makes this different from fast-forward merge?

## Understanding Conflict Markers

```
<<<<<<< HEAD
(Your current branch's version)
=======
(The branch you're merging's version)
>>>>>>> feature/branch-name
```

**Your job:**
- Decide what the final version should be
- Remove the markers
- Test that it works

## CloudStream Conventions Reinforced

When resolving conflicts:
- Test the result (don't just remove markers blindly)
- Consider both developers' intent
- Ask the other developer if unclear
- Commit the resolution immediately

## Resources

- [Git Visual Guide: Conflict Resolution](../../../git-visual-guide.html#conflicts)
- [Git Visual Guide: Merge Types](../../../git-visual-guide.html#merging)
- [Official Git Docs: git-merge](https://git-scm.com/docs/git-merge)

## Need Help?

- **Stuck?** Check [hints.md](hints.md)
- **Employees:** Ask your mentor about conflict resolution strategies
- **Candidates:** Review Git Visual Guide (hints not allowed)

## Next Exercise

**[Exercise 08: Branch from Branch →](../08-branch-from-branch/)**

---

**Pro Tip:** Conflicts are normal and expected in collaborative development. Don't fear them - they're Git's way of asking "both developers changed this, which version is correct?" Getting comfortable with conflicts is key to team productivity.
