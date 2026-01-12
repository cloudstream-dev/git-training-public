# Tier 3: Advanced Git Techniques

## Overview

This tier covers advanced Git techniques used by professional developers. You'll learn to manipulate history safely, recover from mistakes, selectively move commits, and handle complex conflicts. These skills separate good Git users from great ones.

## Time Estimate

**2-3 hours** total (~30-45 minutes per exercise)

These exercises are the most challenging and reflect real professional development scenarios at CloudStream.

## Learning Objectives

By completing Tier 3, you will be able to:

- Clean up messy commit history with interactive rebase
- Recover "lost" commits using reflog
- Selectively copy commits between branches
- Resolve complex multi-file conflicts systematically
- Apply advanced Git techniques with confidence
- Handle professional-level Git scenarios independently

## Important Note: No Hints

**Tier 3 exercises do not include hints files.** You're expected to work at a professional level, using:
- Git's built-in help (`git <command> --help`)
- The [Git Visual Guide](../../git-visual-guide.html)
- Your knowledge from Tiers 1 and 2
- Problem-solving and experimentation

This reflects real professional work where you must solve problems independently.

## Exercises

### [12 - Interactive Rebase](12-interactive-rebase/)
**Time:** ~30 min | **Difficulty:** ⭐⭐⭐⭐

Clean up messy commit history before submitting PRs.

**Key concepts:**
- `git rebase -i` (interactive mode)
- Squashing related commits
- Reordering commits
- Rewriting commit messages
- Professional history management

**You'll learn:** How to transform messy development history into clean, reviewable commits

---

### [13 - Reflog Recovery](13-reflog-recovery/)
**Time:** ~30 min | **Difficulty:** ⭐⭐⭐⭐

Recover commits that appear "lost" after destructive operations.

**Key concepts:**
- Understanding the reflog
- Finding lost commit SHAs
- Recovery from hard reset
- Git's 90-day safety net
- Building confidence to experiment

**You'll learn:** How to recover from "catastrophic" mistakes using Git's safety mechanisms

---

### [14 - Cherry Pick](14-cherry-pick/)
**Time:** ~30 min | **Difficulty:** ⭐⭐⭐

Selectively copy specific commits between branches.

**Key concepts:**
- `git cherry-pick`
- Hotfix workflows
- Backporting fixes
- Branch independence
- When to cherry-pick vs merge

**You'll learn:** How to extract specific fixes from feature branches for production hotfixes

---

### [15 - Complex Conflict Resolution](15-complex-conflict/)
**Time:** ~45 min | **Difficulty:** ⭐⭐⭐⭐⭐

Resolve conflicts across multiple interconnected files.

**Key concepts:**
- Multi-file conflict resolution
- Dependency-based resolution strategy
- Systematic conflict handling
- Preserving work from multiple teams
- Post-resolution verification

**You'll learn:** How to handle real-world complex merge scenarios professionally

---

## Completion Criteria

You've mastered Tier 3 when you can independently:

- [ ] Use interactive rebase to clean up commit history
- [ ] Squash and reorder commits effectively
- [ ] Use reflog to find and recover lost commits
- [ ] Confidently experiment knowing reflog exists
- [ ] Cherry-pick specific commits for hotfixes
- [ ] Resolve complex multi-file conflicts systematically
- [ ] Choose the right advanced technique for each scenario
- [ ] Work at a professional Git level without hints

## CloudStream Advanced Workflows

### Interactive Rebase Before PR

```bash
# Review your messy history
git log --oneline

# Start interactive rebase from main
git rebase -i main

# In editor:
# - Squash WIP commits into features
# - Reorder for logical flow
# - Clean up messages

# Force push (your branch only!)
git push -f origin feature/my-feature
```

### Recovering from Mistakes

```bash
# Oh no, I reset too far!
git reflog

# Find the commit before the mistake
# HEAD@{2}: commit: the work I want back

# Recover
git reset --hard HEAD@{2}

# Or create recovery branch
git branch recovery HEAD@{2}
```

### Hotfix Workflow with Cherry-Pick

```bash
# Bug is fixed in feature branch, need in production NOW
git switch main
git switch -c hotfix/critical-bug

# Cherry-pick just the fix
git log feature/my-feature  # Find SHA
git cherry-pick <SHA>

# Test, merge to main, deploy
git switch main
git merge hotfix/critical-bug
```

### Complex Conflict Strategy

```bash
# Merge creates conflicts in multiple files
git merge feature-branch
# CONFLICT in api.js, config.js, service.js, app.js

# Resolve in dependency order:
# 1. Core modules first (api.js)
# 2. Then consumers (config.js, service.js)
# 3. Finally applications (app.js)

# Stage and complete
git add .
git commit
```

## Advanced Techniques Summary

| Technique | Use Case | Danger Level |
|-----------|----------|--------------|
| Interactive Rebase | Clean history before PR | High (rewrites history) |
| Reflog | Recover lost commits | Low (read-only) |
| Cherry-Pick | Hotfixes, backporting | Medium (creates duplicates) |
| Complex Conflicts | Multi-team merges | Medium (requires careful resolution) |

## Tips for Success

1. **Interactive Rebase:**
   - Always create a backup branch first: `git branch backup`
   - Only rebase your own feature branches
   - Never rebase shared branches
   - Test after rebasing

2. **Reflog:**
   - Reflog keeps data for 90 days
   - Only tracks commits, not uncommitted changes
   - Commit frequently to maximize recovery options
   - Act quickly when you need to recover

3. **Cherry-Pick:**
   - Best for single, isolated commits
   - Creates duplicate commits (watch for conflicts later)
   - Preserve commit messages
   - Test cherry-picked code thoroughly

4. **Complex Conflicts:**
   - Resolve in dependency order (core first)
   - Understand what each team changed and why
   - Preserve intentional changes from both sides
   - Test thoroughly after resolution
   - Ask for help when needed

## Common Advanced Pitfalls

### "I rebased and now my PR is broken"
You rebased a branch that others were reviewing. Never rebase after creating a PR unless you communicate with reviewers. Use merge commits for PR updates.

### "I cherry-picked and now I have merge conflicts everywhere"
Cherry-pick creates duplicate commits. When you later merge the branch you cherry-picked from, Git sees both versions and may conflict. This is why we reserve cherry-pick for hotfixes.

### "My reflog is empty"
Reflog is local only - it doesn't sync to remotes. If you cloned recently, you won't have much reflog history. Also, reflog expires after 90 days or on garbage collection.

### "I resolved conflicts but the code doesn't work"
Conflict resolution isn't just about removing markers - you must ensure the merged code is logically correct. Always test after resolving complex conflicts.

## After Completing Tier 3

**Congratulations!** You've achieved professional-level Git mastery!

You can now:
- ✅ Handle any Git scenario confidently
- ✅ Recover from mistakes using reflog
- ✅ Maintain clean, professional commit history
- ✅ Resolve complex conflicts systematically
- ✅ Use advanced Git techniques appropriately

**You're ready for:**
- Professional software development teams
- Code review responsibilities
- Git mentorship of junior developers
- Complex collaborative workflows
- CloudStream production development

## Further Learning

**Topics to explore next:**
- Git hooks for automation
- Advanced merge strategies
- Git bisect for bug hunting
- Submodules and subtrees
- Git worktrees for parallel work
- Custom Git aliases and scripts

## Resources

- [Git Visual Guide](../../git-visual-guide.html) - Visual explanations of advanced concepts
- [Pro Git Book](https://git-scm.com/book/en/v2) - Comprehensive Git reference
- [Git Documentation](https://git-scm.com/doc) - Official documentation

## Need Help?

- **Stuck on an exercise?** Review Tier 1 and 2 exercises for fundamentals
- **Not sure which technique to use?** Check the "Advanced Techniques Summary" above
- **Want conceptual review?** Check the [Git Visual Guide](../../git-visual-guide.html)
- **Employees:** Discuss advanced scenarios with your mentor
- **Candidates:** Use available resources and problem-solving skills

## Progress Tracking

Keep track of your progress:

- [ ] Exercise 12 - Interactive Rebase
- [ ] Exercise 13 - Reflog Recovery
- [ ] Exercise 14 - Cherry Pick
- [ ] Exercise 15 - Complex Conflict Resolution

---

**Complete all 4 core exercises to achieve Git mastery!**

You'll have skills that put you in the top 1% of Git users.

---

## Bonus Exercises (Optional)

For learners who want additional challenges after completing the core Tier 3 exercises:

### [16 - Git Bisect](16-git-bisect/)
**Time:** ~30 min | **Difficulty:** ⭐⭐⭐⭐

Use binary search to find which commit introduced a bug.

**Key concepts:**
- `git bisect` workflow
- Binary search algorithm for debugging
- Identifying regression commits
- Automated bisect with test scripts

**You'll learn:** How to efficiently track down bugs across hundreds of commits

---

### [17 - Git Blame](17-git-blame/)
**Time:** ~20 min | **Difficulty:** ⭐⭐⭐

Trace code history and attribution line by line.

**Key concepts:**
- `git blame` for line-by-line history
- Understanding code ownership
- Tracing changes through history
- Using blame to understand decisions

**You'll learn:** How to investigate why code exists and who to ask about it

---

**Note:** Bonus exercises are optional and not included in the core curriculum. They are available for learners who want extra practice with advanced Git debugging and investigation techniques.

## [Return to Exercises Overview →](../README.md)

---

**CloudStream Software** | Building Professional Git Expertise
