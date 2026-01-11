# Hints for Exercise 10: Undo Mistakes

## General Approach

Git has multiple undo tools. The right one depends on:
1. Is the commit local or pushed?
2. Do you want to keep the changes or discard them?
3. Are you fixing the last commit or an older one?

**Rule of thumb:** Local commits = reset, Pushed commits = revert

## Common Issues

### "I used reset --hard and lost my work!"

Check `git reflog` - your changes might be recoverable. But this is why we're careful with --hard.

### "Reset says I can't because I have uncommitted changes"

Either commit them, stash them, or use --hard to discard them (if you're sure).

### "Revert created conflicts"

Resolve like a merge conflict, then complete the revert commit.

## Progressive Hints

### Hint 1: Amending (Vague)

The `--amend` flag lets you modify the last commit. It's like "oops, let me fix that before anyone sees it." Works for messages or content.

### Hint 2: Reset Variations (More Specific)

Reset has three modes:
- `--soft`: Move HEAD, keep changes staged
- `--mixed`: Move HEAD, unstage changes (default)
- `--hard`: Move HEAD, discard changes (dangerous!)

### Hint 3: Revert vs Reset (Near-Solution)

**Reset** rewrites history (moves HEAD backwards):
- Good: Clean history
- Bad: Breaks collaborators if used on pushed commits

**Revert** adds new commit that undoes changes:
- Good: Safe for pushed commits
- Bad: More commits in history

### Hint 4: Complete Commands (Almost Complete)

**Amend the commit message:**
```bash
git commit --amend -m "feat(auth): add authentication"
# Note: Fixed typo from "autentication"
```

**Unstage a file:**
```bash
git reset HEAD staged-file.txt
# Or modern way:
git restore --staged staged-file.txt
```

**Uncommit but keep changes staged:**
```bash
git reset --soft HEAD~1
# Moves HEAD back one commit, changes stay staged
# Then you can recommit properly
```

**Discard uncommitted changes:**
```bash
# Make some test changes
echo "test" > test-file.txt
# Discard them
git reset --hard HEAD
# test-file.txt is gone
```

**Revert a commit:**
```bash
# Find the commit hash for temp-feature
git log --oneline
# Revert it
git revert <commit-hash-of-temp-feature>
# Or if it's the last commit:
git revert HEAD
```

## Understanding Reset

### The Three Modes

```
Working Dir → Staging → Repository
```

**--soft:** Only moves repository pointer
- Working dir: Unchanged
- Staging: Unchanged
- Repository: HEAD moved back

**--mixed** (default): Moves pointer and unstages
- Working dir: Unchanged
- Staging: Cleared
- Repository: HEAD moved back

**--hard:** Moves pointer and discards everything
- Working dir: Cleared (DANGER!)
- Staging: Cleared
- Repository: HEAD moved back

### Common Reset Patterns

**Undo last commit, keep changes:**
```bash
git reset HEAD~1  # or --mixed
```

**Undo last commit, keep changes staged:**
```bash
git reset --soft HEAD~1
```

**Discard last commit and all changes:**
```bash
git reset --hard HEAD~1  # BE CAREFUL!
```

**Unstage everything:**
```bash
git reset  # or git reset HEAD
```

## Understanding Revert

### How Revert Works

Revert creates an "opposite" commit:

```
A -- B -- C -- D
              ↑ Revert C
Result: A -- B -- C -- D -- C'
                        ↑ Undoes C
```

C' is a new commit that undoes the changes in C.

### Why Revert is Safe

- Doesn't rewrite history
- Safe for public commits
- Preserves audit trail
- Can be reverted itself if needed

### Revert vs Delete

❌ **Bad:**
```bash
# Someone pushed a bad commit
git reset --hard HEAD~1
git push --force  # Breaks everyone's repo!
```

✅ **Good:**
```bash
git revert HEAD
git push  # Safe, creates undo commit
```

## Decision Tree

**Need to fix something?**

1. **Is it the last commit and not pushed?**
   - → Use `git commit --amend`

2. **Need to uncommit but keep changes?**
   - → Use `git reset --soft HEAD~1`

3. **Need to unstage files?**
   - → Use `git reset HEAD <file>`

4. **Need to discard uncommitted changes?**
   - → Use `git reset --hard HEAD` (careful!)

5. **Need to undo a pushed commit?**
   - → Use `git revert <commit>`

## Useful Commands

```bash
# Amend last commit message
git commit --amend -m "new message"

# Amend last commit (add more changes)
git add forgotten-file.txt
git commit --amend --no-edit

# Unstage file
git reset HEAD <file>
git restore --staged <file>  # Modern way

# Undo last commit, keep changes
git reset HEAD~1

# Undo last commit, keep changes staged
git reset --soft HEAD~1

# Discard all uncommitted changes
git reset --hard HEAD

# Undo commit N commits ago
git reset HEAD~N

# Revert specific commit
git revert <commit-hash>

# Revert last commit
git revert HEAD

# See what you're about to reset
git log --oneline -5
```

## Verification Checklist

Before running verify.sh:

- [ ] Amended commit message (fixed "autentication")
- [ ] Unstaged staged-file.txt
- [ ] Practiced reset operations
- [ ] Created revert commit for temp-feature
- [ ] Working directory clean
- [ ] Understanding when to use each tool

## Resources

- [Git Visual Guide: Three Areas](../../../git-visual-guide.html#three-areas)
- [Pro Git: Undoing Things](https://git-scm.com/book/en/v2/Git-Basics-Undoing-Things)

## Key Takeaway

Git gives you powerful undo tools, but they have different purposes:

- **Amend:** Fix the last commit (local only)
- **Reset:** Move back in history (local only)
- **Revert:** Undo by creating opposite commit (safe for public)

The golden rule: Never rewrite public history. Use revert for pushed commits, reset for local ones.

Practice these techniques now, so when you make a real mistake at CloudStream, you'll know exactly how to fix it safely!
