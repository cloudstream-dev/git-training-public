# Hints for Exercise 07: Resolving Merge Conflicts

## General Approach

Conflicts happen when Git can't automatically merge changes because both branches modified the same lines. Your job is to manually decide what the final version should be.

Three steps:
1. Identify the conflict (Git tells you)
2. Understand both versions (read the markers)
3. Resolve intelligently (combine the best parts)

## Common Issues

### "I don't know which version to keep"

Often the answer is BOTH! In this exercise:
- Main added: port 8080, database config
- Feature added: debug mode, logging config
- Resolution: Keep all the good additions from both

### "I removed the markers but verify still fails"

Make sure you:
- Removed ALL three types of markers: `<<<<<<<`, `=======`, `>>>>>>>`
- The file is valid JSON (use a validator)
- You staged and committed the resolved file

### "Git says I'm still in a merge"

You haven't completed the merge yet. After resolving:
1. `git add <resolved-file>`
2. `git commit` (creates the merge commit)

## Progressive Hints

### Hint 1: Starting the Merge (Vague)

Switch to main branch, then use `git merge feature/update-config`. Git will tell you there's a conflict. Don't panic - conflicts are normal!

### Hint 2: Understanding the Markers (More Specific)

Open config.json. You'll see:
```
<<<<<<< HEAD
(Your current version from main)
=======
(Their version from feature branch)
>>>>>>> feature/update-config
```

Your job: Create a version that has the best of both.

### Hint 3: Resolving the Conflict (Near-Solution)

Both branches added good things:
- Main: Changed port to 8080, added "database": "postgresql"
- Feature: Changed version to "1.1.0", set "debug": true, added "logging": "verbose"

The resolution should include ALL these improvements.

### Hint 4: Complete Resolution (Almost Complete)

**Merge the branches:**
```bash
git switch main
git merge feature/update-config
# Git will report conflict
```

**Edit config.json to this:**
```json
{
    "app": "CloudStream",
    "version": "1.1.0",
    "port": 8080,
    "debug": true,
    "database": "postgresql",
    "logging": "verbose"
}
```

This combines:
- version from feature (1.1.0)
- port from main (8080)
- debug from feature (true)
- database from main (new field)
- logging from feature (new field)

**Complete the merge:**
```bash
git add config.json
git commit
# Default merge message is fine
```

## Understanding Conflicts

### Why did this conflict?

Both branches changed config.json:
- If they changed different lines: Git auto-merges ✅
- If they changed the same lines: Conflict ⚠️

Git doesn't know if port should be 8080 or 3000, so it asks YOU.

### What are the markers?

```
<<<<<<< HEAD
Your current branch's version
=======
The branch you're merging's version
>>>>>>> branch-name
```

### How to resolve?

Three strategies:
1. **Keep yours:** Delete their version, keep yours
2. **Keep theirs:** Delete yours, keep theirs
3. **Combine:** Take best parts from both (most common!)

In this exercise, combining is correct.

## Useful Commands

```bash
# See which files have conflicts
git status

# After resolving, stage the file
git add <file>

# Complete the merge
git commit

# If you mess up, abort the merge
git merge --abort
```

## Verification Checklist

Before running verify.sh:

- [ ] Attempted merge: `git merge feature/update-config`
- [ ] Opened config.json and saw conflict markers
- [ ] Resolved by combining both sets of changes
- [ ] Removed ALL conflict markers
- [ ] File is valid JSON
- [ ] Staged the resolved file: `git add config.json`
- [ ] Completed merge: `git commit`
- [ ] Working directory clean

## Testing Your Resolution

Valid JSON test:
```bash
python3 -m json.tool config.json
# or
node -e "console.log(JSON.parse(require('fs').readFileSync('config.json')))"
```

If invalid, you have a syntax error.

## Resources

- [Git Visual Guide: Conflict Resolution](../../../git-visual-guide.html#conflicts)
- [Pro Git: Basic Merge Conflicts](https://git-scm.com/book/en/v2/Git-Branching-Basic-Branching-and-Merging#_basic_merge_conflicts)

## Key Takeaway

Conflicts aren't errors - they're Git asking for your judgment. When two developers change the same code, someone needs to decide how to combine them. That someone is you!

The best resolutions preserve the intent of both developers while ensuring the code works correctly.
