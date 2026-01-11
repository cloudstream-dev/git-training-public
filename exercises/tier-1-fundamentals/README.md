# Tier 1: Fundamentals

## Overview

This tier covers the essential Git operations you'll use every single day at CloudStream. By the end, you'll be comfortable with repositories, commits, branches, merges, remotes, and pull requests - the foundation of professional Git workflow.

## Time Estimate

**2 hours** total (~20 minutes per exercise)

If you have Git experience, you may complete faster. Take the time you need to truly understand each concept.

## Learning Objectives

By completing Tier 1, you will be able to:

- Initialize repositories and configure Git
- Create atomic, well-formatted commits
- Use the staging area effectively
- Create and manage branches
- Merge branches with fast-forward
- Push/pull to remote repositories
- Prepare pull requests for code review

## Exercises

### [01 - Your First Git Repository](01-first-repo/)
**Time:** ~20 min | **Difficulty:** ⭐

Initialize a repository, configure Git, and make your first commits.

**Key concepts:**
- `git init`, `git config`, `git add`, `git commit`
- CloudStream commit message format
- Repository structure

**You'll learn:** How to start any new project with Git

---

### [02 - Understanding the Staging Area](02-staging-area/)
**Time:** ~20 min | **Difficulty:** ⭐⭐

Selectively stage changes to create atomic, focused commits.

**Key concepts:**
- Working directory vs staging area vs repository
- Selective staging with `git add`
- Composing logical commits

**You'll learn:** How to craft clean commit history even when working on multiple things

---

### [03 - Basic Branching](03-basic-branching/)
**Time:** ~20 min | **Difficulty:** ⭐⭐

Create feature branches and understand branch isolation.

**Key concepts:**
- `git branch`, `git switch`, `git checkout`
- Branch naming conventions
- Work isolation between branches

**You'll learn:** How to develop features without affecting main codebase

---

### [04 - Simple Merge](04-simple-merge/)
**Time:** ~20 min | **Difficulty:** ⭐⭐

Perform fast-forward merges and clean up merged branches.

**Key concepts:**
- Fast-forward merges
- `git merge`, `git branch -d`
- Linear history

**You'll learn:** How to integrate completed features back to main

---

### [05 - Remote Basics](05-remote-basics/)
**Time:** ~20 min | **Difficulty:** ⭐⭐

Connect to remote repositories and push/pull branches.

**Key concepts:**
- `git remote`, `git push`, `git pull`
- Tracking branches
- Local vs remote branches

**You'll learn:** How to share your work via GitHub

---

### [06 - Pull Request Workflow](06-pr-workflow/)
**Time:** ~20 min | **Difficulty:** ⭐⭐

Prepare branches for pull request submission and write PR descriptions.

**Key concepts:**
- PR preparation checklist
- Writing clear PR descriptions
- CloudStream PR template

**You'll learn:** Complete feature development cycle at CloudStream

---

## Completion Criteria

You've mastered Tier 1 when you can independently:

- [ ] Initialize a new repository and make well-formatted commits
- [ ] Stage specific changes to create atomic commits
- [ ] Create feature branches following CloudStream naming conventions
- [ ] Merge completed features back to main
- [ ] Push and pull branches to/from remotes
- [ ] Prepare pull requests with clear descriptions
- [ ] Explain Git's three areas (working dir, staging, repository)
- [ ] Describe the difference between local and remote branches

## CloudStream Conventions Reinforced

**Branch Naming:**
```
feature/user-authentication
bugfix/memory-leak
hotfix/security-patch
```

**Commit Messages:**
```
type(scope): short description

Optional longer explanation of why this change was needed.
```

**Types:** feat, fix, docs, style, refactor, test, chore

**PR Requirements:**
- Clear summary (what and why)
- Bullet list of changes
- Testing verification
- Follow CloudStream template

## Tips for Success

1. **Read instructions carefully** - Every detail matters
2. **Run verify.sh frequently** - Catch mistakes early
3. **Use hints progressively** - Try yourself first, then check hints
4. **Take your time** - Deep understanding > speed
5. **Ask questions** - Your mentor is here to help (employees)

## Common Pitfalls

### "I keep making commits with vague messages"
Practice the CloudStream format: `type(scope): description`
- Good: `feat(auth): add password reset function`
- Bad: `update`, `fix`, `changes`

### "I accidentally committed to main instead of a feature branch"
Check which branch you're on before committing: `git branch` or `git status`
Always create feature branches for new work.

### "I staged the wrong files"
Unstage with: `git reset HEAD <file>`
Then stage the correct files.

### "My verify.sh keeps failing"
Read the error messages carefully - they tell you exactly what's wrong.
Check hints.md for guidance.

## After Completing Tier 1

You now have the fundamentals! Every Git operation at CloudStream builds on these basics.

**Next steps:**
- Review any exercises where you struggled
- Practice creating commits in your own projects
- Move to Tier 2 when you're confident

**Ready to continue?**

## [Start Tier 2: Collaboration →](../tier-2-collaboration/)

Tier 2 covers team workflows: resolving conflicts, managing dependencies, stashing work, undoing mistakes, and rebasing.

---

## Need Help?

- **Stuck on an exercise?** Check that exercise's hints.md file
- **Not sure what to do next?** Complete exercises in order (01 → 06)
- **Want to review a concept?** Check the [Git Visual Guide](../../git-visual-guide.html)
- **Employees:** Ask your mentor! That's what they're there for.

## Progress Tracking

Keep track of your progress:

- [ ] Exercise 01 - Your First Git Repository
- [ ] Exercise 02 - Understanding the Staging Area
- [ ] Exercise 03 - Basic Branching
- [ ] Exercise 04 - Simple Merge
- [ ] Exercise 05 - Remote Basics
- [ ] Exercise 06 - Pull Request Workflow

---

**CloudStream Software** | Building Excellence Through Strong Fundamentals
