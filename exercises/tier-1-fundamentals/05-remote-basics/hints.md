# Hints for Exercise 05: Remote Basics

## General Approach

A remote is a version of your repository hosted elsewhere (like GitHub). You sync with remotes using push (upload) and pull (download).

Key concepts:
- **Remote:** A connection to another repository
- **Origin:** Conventional name for your main remote
- **Tracking:** Association between local and remote branches

## Common Issues

### "Permission denied" or "could not read from remote"

You're likely using the wrong path. The remote is at `../remote.git` (relative path from exercise-work).

### "Updates were rejected"

You might be trying to push without setting up the branch first. Use `-u` flag on first push.

### "fatal: 'origin' does not appear to be a git repository"

The remote hasn't been added yet. Use `git remote add origin <path>`.

## Progressive Hints

### Hint 1: Adding a Remote (Vague)

Git needs to know where the remote repository is located. There's a command to add remote connections. You give the remote a name (conventionally "origin") and specify its location.

### Hint 2: Pushing Branches (More Specific)

The `git push` command sends your commits to a remote. On the first push of a branch, use the `-u` flag (set-upstream) to establish tracking. This lets future pushes/pulls work without specifying the remote and branch.

### Hint 3: Creating Feature Branch (Near-Solution)

After pushing main:
1. Create a new branch: `git switch -c feature/api-integration`
2. Make any change and commit it
3. Push with tracking: `git push -u origin feature/api-integration`

### Hint 4: Complete Workflow (Almost Complete)

**Add the remote:**
```bash
git remote add origin ../remote.git
git remote -v  # Verify
```

**Push main branch:**
```bash
git push -u origin main
# -u sets up tracking
```

**Create and push feature branch:**
```bash
git switch -c feature/api-integration
echo "// API integration code" > api.js
git add api.js
git commit -m "feat(api): add api integration module"
git push -u origin feature/api-integration
```

**Verify everything:**
```bash
git branch -a  # Shows local and remote branches
git branch -vv  # Shows tracking relationships
```

## Understanding Remotes

### What is a remote?

A remote is a bookmark to another repository. Usually it's on GitHub, but in this exercise it's a local bare repository simulating GitHub.

### Why "origin"?

"Origin" is just a convention. You could name it anything, but everyone uses "origin" for the primary remote. It's like naming your main branch "main" - a convention everyone follows.

### Local vs Remote Branches

- **Local branch:** `main`, `feature/api-integration`
- **Remote tracking branch:** `origin/main`, `origin/feature/api-integration`
- **Remote branch:** The actual branch on the remote server

### Tracking Branches

When a local branch "tracks" a remote branch:
- `git push` knows where to push
- `git pull` knows where to pull from
- `git status` shows if you're ahead/behind

Without tracking, you'd need to specify every time:
```bash
git push origin main  # Without tracking
git push              # With tracking (knows to push to origin/main)
```

## Useful Commands

```bash
# List remotes
git remote -v

# Add a remote
git remote add <name> <url>

# Remove a remote
git remote remove <name>

# Push with tracking
git push -u origin <branch-name>

# Push (when tracking is set up)
git push

# List all branches (local and remote)
git branch -a

# Show tracking relationships
git branch -vv

# Fetch updates from remote
git fetch origin

# Pull updates (fetch + merge)
git pull
```

## Real-World Workflow

At CloudStream, the typical workflow:

1. **Clone repository** (sets up origin automatically)
   ```bash
   git clone https://github.com/cloudstream-dev/project.git
   ```

2. **Create feature branch**
   ```bash
   git switch -c feature/new-feature
   ```

3. **Make commits**
   ```bash
   git commit -m "feat: add new feature"
   ```

4. **Push to GitHub** (first time with -u)
   ```bash
   git push -u origin feature/new-feature
   ```

5. **Subsequent pushes** (tracking is set up)
   ```bash
   git push
   ```

## Verification Checklist

Before running verify.sh:

- [ ] Added remote named "origin"
- [ ] Pushed main branch with `-u` flag
- [ ] Created feature/api-integration branch
- [ ] Made at least one commit on feature branch
- [ ] Pushed feature branch with `-u` flag
- [ ] Both branches track their remote counterparts

Check with:
```bash
git remote -v  # Shows origin
git branch -vv  # Shows tracking
git branch -a   # Shows all branches
```

## Resources

- [Git Visual Guide: Remote Sync](../../../git-visual-guide.html#remotes)
- [Pro Git: Working with Remotes](https://git-scm.com/book/en/v2/Git-Basics-Working-with-Remotes)

## Key Takeaway

Remotes enable collaboration. By pushing your branches to a remote (GitHub), team members can see your work, review it, and integrate it. The tracking relationship makes this workflow smooth and automatic.

Every Git workflow at CloudStream involves remotes - this is fundamental!
