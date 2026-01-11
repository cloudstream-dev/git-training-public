# Hints for Exercise 03: Basic Branching

## General Approach

Branches in Git are just movable pointers to commits. When you create a branch, you're creating a new pointer. When you switch branches, Git updates your working directory to match that branch's commit.

Key commands:
- Create branch: `git branch <name>` or `git switch -c <name>`
- Switch branch: `git switch <name>` or `git checkout <name>`
- List branches: `git branch`

## Common Issues

### "I created a branch but I'm still on main"

Creating a branch (`git branch feature/user-login`) doesn't automatically switch to it. You need a separate command to switch: `git switch feature/user-login`.

Or combine both: `git switch -c feature/user-login`

### "My files disappeared when I switched branches"

They didn't disappear! They're still in the feature branch. Git updates your working directory when you switch branches. Switch back to see your files again.

### "I made commits on main instead of the feature branch"

Check which branch you're on before committing: `git branch` (current branch has a `*`) or `git status` shows current branch.

## Progressive Hints

### Hint 1: Creating the Branch (Vague)

Git has a command specifically for creating branches. The branch name should follow the pattern `feature/description`. Think about what you're building - a user login system.

### Hint 2: Switching Branches (More Specific)

There are two ways to switch branches:
- Modern Git: `git switch <branch-name>`
- Traditional: `git checkout <branch-name>`

Both do the same thing. After switching, verify with `git branch` - the current branch will have a `*` next to it.

### Hint 3: Making Commits on the Branch (Near-Solution)

Once on your feature branch:
1. Create files (login.js, auth.js)
2. Add meaningful content to each
3. Stage each file: `git add <file>`
4. Commit each file separately with proper messages

Remember CloudStream format: `feat(scope): description`

### Hint 4: Complete Workflow (Almost Complete)

**Create and switch to feature branch:**
```bash
# Option 1: Two steps
git branch feature/user-login
git switch feature/user-login

# Option 2: One step (recommended)
git switch -c feature/user-login
```

**Create login.js and commit:**
```bash
echo "function login(user, pass) { /* TODO */ }" > login.js
git add login.js
git commit -m "feat(auth): add login function"
```

**Create auth.js and commit:**
```bash
echo "function authenticate(token) { /* TODO */ }" > auth.js
git add auth.js
git commit -m "feat(auth): add authentication helpers"
```

**Verify branch isolation:**
```bash
git switch main       # Switch to main
ls                    # login.js and auth.js should NOT be here
git switch feature/user-login  # Switch back
ls                    # Files should reappear
```

## Understanding Branches

### What is a branch?

A branch is a pointer to a commit. When you commit on a branch, the branch pointer moves to the new commit.

```
main:    A -- B
                \
feature:         C -- D
```

Main points to B, feature points to D.

### Why branches?

- **Isolation:** Work on features without affecting main
- **Experimentation:** Try things without risk
- **Collaboration:** Multiple people work simultaneously
- **Organization:** Clear separation of concerns

### Branch naming conventions

CloudStream uses:
- `feature/user-login` - New features
- `bugfix/memory-leak` - Bug fixes
- `hotfix/security-patch` - Urgent fixes

Lowercase, hyphens (not underscores), descriptive.

## Useful Commands

```bash
# List all branches (* shows current)
git branch

# List all branches with more info
git branch -v

# See which branch you're on
git status

# Visualize branch history
git log --all --graph --oneline

# Create branch
git branch feature/user-login

# Create AND switch to branch (modern)
git switch -c feature/user-login

# Switch to existing branch
git switch feature/user-login

# Switch to existing branch (traditional)
git checkout feature/user-login
```

## Verification Checklist

Before running verify.sh:

- [ ] Created branch named `feature/user-login` (exact name matters!)
- [ ] Switched to that branch
- [ ] Created `login.js` with content
- [ ] Committed `login.js`
- [ ] Created `auth.js` with content
- [ ] Committed `auth.js`
- [ ] On `feature/user-login` branch (not main)
- [ ] Main branch still has only 2 commits

Check: `git log --all --oneline --graph` should show:
- main with 2 commits
- feature/user-login with 4 commits (same 2 as main, plus 2 new)

## Resources

- [Git Visual Guide: Branch Pointers](../../../git-visual-guide.html#branches)
- [Pro Git: Git Branching](https://git-scm.com/book/en/v2/Git-Branching-Branches-in-a-Nutshell)

## Key Takeaway

Branches are lightweight and cheap in Git. Create them freely! The standard workflow at CloudStream is:
1. Create feature branch from main
2. Develop on feature branch
3. Merge back to main when done

You'll practice the merge part in the next exercise.
