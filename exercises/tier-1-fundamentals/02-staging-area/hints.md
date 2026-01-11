# Hints for Exercise 02: Understanding the Staging Area

## General Approach

The staging area is Git's "preparation zone" for commits. Think of it as composing a package:
- Working directory = all your stuff
- Staging area = items you've selected to ship
- Commit = sealed package sent to the repository

Key insight: You can stage specific files while leaving others unstaged.

## Common Issues

### "I accidentally staged the wrong file"

Use `git reset HEAD <file>` to unstage a file without losing changes.

### "I'm not sure which files to commit together"

Ask yourself: "Does this group of changes accomplish one logical goal?" If you're changing multiple unrelated things, split them into separate commits.

### "All my files are in one commit"

You need to stage files selectively. Don't use `git add .` which stages everything. Instead, stage specific files: `git add bugfix.js`

## Progressive Hints

### Hint 1: Understanding the Task (Vague)

You have 3 different types of changes:
- A bug fix (defensive programming)
- A new feature (new function)
- Documentation (explaining the changes)

Each should be in its own commit with an appropriate type prefix.

### Hint 2: The Staging Workflow (More Specific)

The pattern for each commit is:
1. Stage only the specific file you want to commit
2. Create a commit with that file
3. Move to the next file

Don't stage all files at once. Think: `git add <one-file>`, then `git commit`, then repeat.

### Hint 3: Commit Order Matters (Near-Solution)

The verification expects commits in this order:
1. First: the bug fix (bugfix.js) with type `fix`
2. Second: the new feature (feature.js) with type `feat`
3. Third: the documentation (docs.md) with type `docs`

This order makes logical sense: fix bugs, add features, document changes.

### Hint 4: Specific Commands (Almost Complete)

For each commit, follow this pattern:

**First commit (bug fix):**
```bash
git add bugfix.js
git commit -m "fix(calculate): add null check for item prices"
```

**Second commit (feature):**
```bash
git add feature.js
git commit -m "feat(users): add createUser function"
```

**Third commit (documentation):**
```bash
git add docs.md
git commit -m "docs(api): document user and calculation functions"
```

## Checking Your Work

Use these commands to verify:

```bash
# See which files are modified
git status

# See what changes are in a file
git diff bugfix.js

# See what's staged
git diff --staged

# See your commit history
git log --oneline

# See files changed in the last commit
git show --name-only HEAD
```

## Understanding the Staging Area

### Why have a staging area at all?

Without staging:
- You'd have to commit all changes at once
- Can't compose logical commits from partial work
- Hard to review what you're about to commit

With staging:
- Select exactly what goes into each commit
- Create atomic commits even when working on multiple things
- Review staged changes before committing

### Real-world example

Imagine you're working on a feature when you notice a typo in documentation:
1. Fix the typo
2. Stage just the documentation: `git add README.md`
3. Commit the doc fix: `git commit -m "docs: fix typo"`
4. Continue working on your feature
5. When done, stage and commit the feature separately

Result: Clean history where docs and feature are separate commits.

## Common Mistakes to Avoid

1. **Using `git add .`** - Stages everything, defeats the purpose of selective staging
2. **One big commit** - Mixing bug fixes, features, and docs in one commit
3. **Wrong order** - Committing in random order instead of logical sequence
4. **Vague messages** - "update files" instead of "fix(calculate): add null check"

## Still Stuck?

### How do I see what's in each file?

```bash
# From the exercise-work directory
cat bugfix.js      # Shows bug fix
cat feature.js     # Shows new feature
cat docs.md        # Shows documentation
```

### How do I know what to stage?

```bash
git status  # Shows modified files in red (not staged)
```

After staging a file:
```bash
git status  # File shows in green (staged for commit)
```

### How do I verify I did it right?

```bash
# Should show 4 total commits (1 initial + 3 yours)
git log --oneline

# Should show your 3 commits with appropriate types
git log --oneline -3
```

## Resources

- [Git Visual Guide: Three Areas](../../../git-visual-guide.html#three-areas)
- [Pro Git: Recording Changes](https://git-scm.com/book/en/v2/Git-Basics-Recording-Changes-to-the-Repository)

## Key Takeaway

The staging area lets you craft precise, atomic commits even when you have many changes in your working directory. This is one of Git's most powerful features for creating clean, professional commit history.

Master this now, and you'll write better commits for your entire career!
