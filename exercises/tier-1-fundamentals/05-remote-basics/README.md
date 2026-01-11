# Exercise 05: Remote Basics

## Learning Objectives

By completing this exercise, you will:
- Add a remote repository
- Push branches to a remote
- Set up tracking branches
- Understand the relationship between local and remote branches

## Scenario

You've been developing locally and now need to share your work with the team via GitHub. You'll add a remote repository, push your main branch, and set up a feature branch to track its remote counterpart.

This is essential for collaboration at CloudStream - all work goes through GitHub.

## Prerequisites

- Completed Exercise 04
- Understand [Remote Sync](../../../git-visual-guide.html#remotes) from the visual guide
- Familiarity with local vs remote concepts

## Setup

```bash
cd exercises/tier-1-fundamentals/05-remote-basics
./setup.sh
```

Creates a local repository and a bare repository simulating GitHub.

## Your Task

### Task 1: Inspect the Setup

Understand the current state.

**Steps:**
1. Navigate to `exercise-work/`
2. Run `git remote -v` to see if any remotes exist
3. Run `git branch -a` to see all branches

**Success criteria:**
- No remotes configured yet
- Only local branches visible

### Task 2: Add a Remote

Connect your local repository to the "remote" repository.

**Steps:**
1. Add a remote named "origin" pointing to `../remote.git`
2. Verify the remote was added

**Success criteria:**
- Remote "origin" exists
- `git remote -v` shows fetch and push URLs

### Task 3: Push Main Branch

Push your main branch to the remote.

**Steps:**
1. Push the main branch to origin
2. Set up tracking with the `-u` flag

**Success criteria:**
- Main branch pushed successfully
- Tracking relationship established
- `git branch -vv` shows main tracking origin/main

### Task 4: Create and Push a Feature Branch

Create a new feature branch and push it to the remote.

**Steps:**
1. Create a branch named `feature/api-integration`
2. Make a commit on this branch (create any file)
3. Push the branch to origin with tracking

**Success criteria:**
- feature/api-integration branch exists locally
- Branch pushed to remote
- Tracking relationship set up
- `git branch -a` shows both local and remote branches

### Task 5: Verify Remote State

Confirm everything is properly synced.

**Steps:**
1. List all branches including remotes
2. Verify both main and feature are on the remote
3. Check tracking relationships

**Success criteria:**
- `origin/main` exists
- `origin/feature/api-integration` exists
- Both local branches track their remote counterparts

## Verification

```bash
./verify.sh
```

Expected output:
```
✓ Repository initialized
✓ Remote 'origin' configured
✓ Main branch pushed to remote
✓ Main branch tracks origin/main
✓ Feature branch exists locally
✓ Feature branch pushed to remote
✓ Feature branch tracks remote
All checks passed! (7/7)
```

## Reflection Questions

1. **What is a remote repository?**
   - How is it different from your local repository?

2. **What does "tracking" mean?**
   - What's the benefit of tracking branches?

3. **What's the difference between `git push` and `git push -u`?**
   - When would you use each?

4. **Why is the remote called "origin"?**
   - Could it be called something else?

## CloudStream Conventions Reinforced

At CloudStream:
- Always use "origin" for the main remote (GitHub)
- Set up tracking branches with `-u` on first push
- Push feature branches before creating PRs

## Resources

- [Git Visual Guide: Remote Sync](../../../git-visual-guide.html#remotes)
- [Official Git Docs: git-remote](https://git-scm.com/docs/git-remote)
- [Official Git Docs: git-push](https://git-scm.com/docs/git-push)
- [Official Git Docs: git-clone](https://git-scm.com/docs/git-clone)

## Need Help?

- **Stuck?** Check [hints.md](hints.md)
- **Employees:** Ask your mentor about remote workflows
- **Candidates:** Review Git Visual Guide (hints not allowed)

## Next Exercise

**[Exercise 06: PR Workflow →](../06-pr-workflow/)**

---

**Pro Tip:** The `-u` flag (or `--set-upstream`) on your first push sets up tracking so future `git push` and `git pull` commands know which remote branch to use automatically.
