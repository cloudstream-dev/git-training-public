# Tier 2: Collaboration

## Overview

This tier focuses on team workflows - the Git skills you need when working with other developers. You'll learn to handle conflicts, manage dependencies, switch contexts safely, undo mistakes, and maintain clean history through rebasing.

## Time Estimate

**3 hours** total (~35 minutes per exercise)

These exercises are more complex than Tier 1 and reflect real collaborative development scenarios at CloudStream.

## Learning Objectives

By completing Tier 2, you will be able to:

- Resolve merge conflicts confidently
- Manage feature branch dependencies
- Use stash for context switching
- Safely undo commits and mistakes
- Rebase for linear history
- Choose appropriate workflows for team scenarios

## Exercises

### [07 - Resolving Merge Conflicts](07-merge-conflict/)
**Time:** ~40 min | **Difficulty:** ⭐⭐⭐

Recognize, understand, and resolve merge conflicts.

**Key concepts:**
- Three-way merges
- Conflict markers (`<<<<<<<`, `=======`, `>>>>>>>`)
- Manual conflict resolution
- Testing after resolution

**You'll learn:** How to handle situations where Git can't automatically merge changes

---

### [08 - Branch from Branch](08-branch-from-branch/)
**Time:** ~35 min | **Difficulty:** ⭐⭐

Create feature branches from other feature branches to manage dependencies.

**Key concepts:**
- Branch hierarchies
- Feature dependencies
- Independent work streams
- Branch relationships

**You'll learn:** How to work on features that depend on unreleased work

---

### [09 - Stash Basics](09-stash-basics/)
**Time:** ~30 min | **Difficulty:** ⭐⭐

Save work-in-progress temporarily to switch contexts.

**Key concepts:**
- `git stash`, `git stash pop`, `git stash apply`
- Context switching
- Temporary work storage
- Stash management

**You'll learn:** How to handle interruptions without messy commits

---

### [10 - Undo Mistakes](10-undo-mistakes/)
**Time:** ~40 min | **Difficulty:** ⭐⭐⭐

Safely correct commits using amend, reset, and revert.

**Key concepts:**
- `git commit --amend`
- `git reset --soft`, `--mixed`, `--hard`
- `git revert`
- Local vs public commits

**You'll learn:** When to use each undo tool and how to fix mistakes safely

---

### [11 - Rebase Basics](11-rebase-basics/)
**Time:** ~35 min | **Difficulty:** ⭐⭐⭐

Maintain linear history by rebasing feature branches onto main.

**Key concepts:**
- `git rebase`
- Linear vs branching history
- Rebase vs merge trade-offs
- Conflict resolution during rebase

**You'll learn:** CloudStream's preferred workflow for keeping clean history

---

## Completion Criteria

You've mastered Tier 2 when you can independently:

- [ ] Recognize and resolve merge conflicts without hesitation
- [ ] Create and manage dependent feature branches
- [ ] Use stash effectively for context switching
- [ ] Choose the right undo tool (amend vs reset vs revert)
- [ ] Rebase feature branches onto updated main
- [ ] Explain when to use rebase vs merge
- [ ] Handle rebase conflicts systematically
- [ ] Maintain clean, linear history in team environments

## CloudStream Collaboration Workflows

### Standard Feature Development

1. **Start feature:** `git switch -c feature/new-feature`
2. **Develop:** Make atomic commits with good messages
3. **Before PR:** `git rebase main` (update with latest)
4. **Resolve conflicts:** If rebase has conflicts
5. **Force push:** `git push -f origin feature/new-feature`
6. **Create PR:** With clear description
7. **After review:** Merge to main

### Handling Conflicts

**During merge:**
1. Identify conflicted files: `git status`
2. Open files, resolve conflicts
3. Remove markers: `<<<<<<<`, `=======`, `>>>>>>>`
4. Stage: `git add <file>`
5. Complete merge: `git commit`

**During rebase:**
1. Resolve conflict in current commit
2. Stage: `git add <file>`
3. Continue: `git rebase --continue`
4. Repeat for remaining commits

### When to Use Each Tool

**Stash:** Temporary interruptions, need clean working directory
**Amend:** Fix last commit (local only)
**Reset:** Undo local commits, unstage files
**Revert:** Undo public commits safely
**Rebase:** Update feature branch, clean history before PR
**Merge:** Integrate features, preserve exact history

## Tips for Success

1. **Communicate with your team** - Especially for dependent branches
2. **Commit frequently** - Easier to rebase small commits
3. **Pull before starting work** - Reduces conflicts
4. **Test after resolving conflicts** - Don't just remove markers
5. **Never rebase public branches** - Only your feature branches

## Common Pitfalls

### "I'm afraid of conflicts"
Conflicts are normal! They're Git asking "both of you changed this, which version is correct?" Practice resolving them and they'll become routine.

### "I used reset --hard and lost work"
That's why we practice in exercises first. In real work, only use --hard when you're absolutely certain.

### "I rebased main and now everyone's repo is broken"
Never rebase shared branches! Only rebase your feature branches. This is the golden rule.

### "My rebase has tons of conflicts"
Either main changed a lot, or you haven't rebased in a while. Resolve them one commit at a time using `git rebase --continue`.

## After Completing Tier 2

You now have solid collaboration skills! You can work effectively with a team, handle conflicts, and maintain clean history.

**Next steps:**
- Review any exercises where you struggled
- Practice rebasing in real projects
- Move to Tier 3 when you're confident

**Ready for advanced techniques?**

## [Start Tier 3: Advanced →](../tier-3-advanced/)

Tier 3 covers advanced Git techniques: interactive rebasing, reflog recovery, cherry-picking, and complex conflict resolution.

---

## Need Help?

- **Stuck on an exercise?** Check that exercise's hints.md file
- **Not sure what to do next?** Complete exercises in order (07 → 11)
- **Want to review a concept?** Check the [Git Visual Guide](../../git-visual-guide.html)
- **Employees:** Ask your mentor! Collaboration workflows are complex.

## Progress Tracking

Keep track of your progress:

- [ ] Exercise 07 - Resolving Merge Conflicts
- [ ] Exercise 08 - Branch from Branch
- [ ] Exercise 09 - Stash Basics
- [ ] Exercise 10 - Undo Mistakes
- [ ] Exercise 11 - Rebase Basics

---

**CloudStream Software** | Mastering Collaboration Through Practice
