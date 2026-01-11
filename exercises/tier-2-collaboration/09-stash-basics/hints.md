# Hints for Exercise 09: Stash Basics

## General Approach

Stash is like a temporary clipboard for your uncommitted changes. You put them aside, do something else, then bring them back when you're ready to continue.

Three basic operations:
1. **Save:** `git stash` - Put changes aside
2. **View:** `git stash list` - See what's stashed
3. **Restore:** `git stash pop` - Bring changes back

## Common Issues

### "I lost my changes!"

They're not lost! Check `git stash list` - your changes are there. Use `git stash pop` to restore them.

### "Stash says there are no local changes"

You might have already stashed, or committed the changes. Check `git status` and `git stash list`.

### "Apply failed with conflicts"

The stash has changes that conflict with current state. Resolve like a merge conflict, then `git stash drop` the stash.

## Progressive Hints

### Hint 1: Basic Stash Workflow (Vague)

Stash saves your uncommitted changes and makes your working directory clean. This lets you switch branches without committing half-finished work. Later, you can apply the stash to get your changes back.

### Hint 2: The Commands (More Specific)

Key commands:
- `git stash` or `git stash push` - Save changes
- `git stash list` - See what's stashed
- `git stash pop` - Apply and remove latest stash
- `git stash apply` - Apply but keep stash (safer)

### Hint 3: Step-by-Step Workflow (Near-Solution)

1. Stash your work: `git stash push -m "WIP: new feature"`
2. Do urgent work on different branch
3. Return and apply: `git stash pop`
4. Continue where you left off

### Hint 4: Complete Solution (Almost Complete)

**Check uncommitted changes:**
```bash
git status
# Should show feature.js (new) and app.js (modified)
```

**Stash them:**
```bash
git stash push -m "WIP: implementing new feature"
git status
# Should now be clean
```

**Do urgent work:**
```bash
git switch -c bugfix/urgent-fix
echo "// Quick fix" > bugfix.txt
git add bugfix.txt
git commit -m "fix(urgent): apply urgent bug fix"
```

**Return to feature work:**
```bash
git switch main  # or create feature branch
git stash pop
# Changes are back!
```

**Complete the feature:**
```bash
# Finish implementing feature.js
echo "function newFeature() { return 'complete'; }" > feature.js
git add feature.js app.js
git commit -m "feat(app): implement new feature"
```

## Understanding Stash

### What gets stashed?

- Modified tracked files
- Staged changes (by default)

Optional (with flags):
- Untracked files (`-u`)
- Ignored files (`-a`)

### Stash is a stack

Stashes are stored in a stack (LIFO - Last In, First Out):

```
git stash list
stash@{0}: WIP on main: message 3 (most recent)
stash@{1}: WIP on main: message 2
stash@{2}: WIP on main: message 1 (oldest)
```

### Pop vs Apply

**pop:** Apply and remove stash
```bash
git stash pop  # Apply stash@{0} and delete it
```

**apply:** Apply but keep stash
```bash
git stash apply  # Apply stash@{0} but keep it in list
```

Use `apply` when:
- You want to apply the same stash to multiple branches
- You're not sure if the apply will work

### Managing multiple stashes

```bash
# List all stashes
git stash list

# Apply specific stash
git stash apply stash@{1}

# Drop specific stash
git stash drop stash@{0}

# Clear all stashes
git stash clear
```

## Real-World Scenarios

### Scenario 1: Interrupted Work
You're coding when urgent bug report comes in.
- Stash current work
- Fix bug on hotfix branch
- Return and pop stash
- Continue feature

### Scenario 2: Wrong Branch
You've been coding on main instead of a feature branch!
- Stash your changes
- Create proper feature branch
- Pop stash on feature branch
- Commit properly

### Scenario 3: Pull with Local Changes
You have uncommitted changes but need to pull latest.
- Stash changes
- Pull updates
- Pop stash
- Resolve any conflicts

## Useful Commands

```bash
# Stash with message
git stash push -m "description of what I'm working on"

# List all stashes
git stash list

# Show what's in a stash
git stash show
git stash show -p  # See full diff

# Apply latest stash and remove it
git stash pop

# Apply latest stash but keep it
git stash apply

# Apply specific stash
git stash apply stash@{1}

# Delete a stash
git stash drop stash@{0}

# Delete all stashes
git stash clear
```

## Verification Checklist

Before running verify.sh:

- [ ] Stashed the initial uncommitted changes
- [ ] Created bugfix/urgent-fix branch
- [ ] Made a commit on bugfix branch
- [ ] Applied the stash (pop or apply)
- [ ] Completed and committed the feature
- [ ] Working directory is clean
- [ ] No stashes remain in stash list

## Resources

- [Git Visual Guide: Three Areas](../../../git-visual-guide.html#three-areas)
- [Pro Git: Stashing and Cleaning](https://git-scm.com/book/en/v2/Git-Tools-Stashing-and-Cleaning)

## Key Takeaway

Stash is your safety net for interruptions. It lets you quickly context-switch without losing work or making messy commits. Use it liberally when you need to switch focus but aren't ready to commit.

Think of stash as: "I need to put this down for a moment, but I'll be back."
