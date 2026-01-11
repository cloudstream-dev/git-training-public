# Exercise 15: Complex Conflict Resolution

## Learning Objectives

By completing this exercise, you will:
- Resolve conflicts across multiple interconnected files
- Understand dependency relationships during conflict resolution
- Systematically approach complex merge scenarios
- Test and verify resolution correctness
- Build confidence handling real-world merge conflicts

## Scenario

Two teams have been working in parallel on the CloudStream application. Team A refactored the API module and updated all its consumers. Team B added new features using the old API structure. Now you need to merge these branches, and conflicts exist in 4 interconnected files. You must resolve them systematically, ensuring all dependencies remain correct and the code functions properly.

This represents real CloudStream scenarios where multiple developers work simultaneously, creating complex conflicts that require careful, systematic resolution.

## Prerequisites

- Completed Tier 1 and Tier 2
- Comfortable with conflict resolution
- Understanding of code dependencies
- Professional-level Git skills

## Setup

```bash
cd exercises/tier-3-advanced/15-complex-conflict
./setup.sh
```

Creates a repository with complex conflicts across 4 interconnected files.

## Your Task

### Task 1: Attempt the Merge

Start the merge process and identify all conflicts.

**Steps:**
1. Navigate to `exercise-work/`
2. Ensure you're on the `team-a/api-refactor` branch
3. Attempt to merge `team-b/new-features`
4. Git will report conflicts
5. Run `git status` to see all conflicted files

**Success criteria:**
- Merge initiated
- All conflicted files identified
- You understand the scope (4 files)
- You have a resolution plan

### Task 2: Analyze the Conflicts

Understand what each team changed and why conflicts occurred.

**Steps:**
1. Open each conflicted file
2. Identify the conflict markers in each
3. Understand what Team A changed (current/HEAD)
4. Understand what Team B changed (incoming)
5. Map dependencies between files

**Success criteria:**
- You know what changed in each file
- You understand the relationships
- You have a resolution strategy
- You know which files to resolve first

### Task 3: Resolve Conflicts Systematically

Fix conflicts in dependency order.

**Steps:**
1. Start with the core module (api.js)
2. Resolve to use Team A's refactored API structure
3. Move to consumer files (config.js, service.js, app.js)
4. Update consumers to use refactored API
5. Preserve Team B's new features
6. Remove all conflict markers
7. Ensure code consistency

**Success criteria:**
- All conflicts resolved
- No conflict markers remain
- API refactoring preserved
- New features preserved
- All dependencies correct

### Task 4: Stage and Complete the Merge

Finalize the merge with proper commit message.

**Steps:**
1. Stage all resolved files: `git add <files>`
2. Verify `git status` shows "All conflicts fixed"
3. Complete merge: `git commit`
4. Write descriptive merge commit message
5. Verify merge commit exists

**Success criteria:**
- All files staged
- Merge committed successfully
- Merge commit has clear message
- History shows merge

### Task 5: Test the Resolution

Verify the merged code is correct.

**Steps:**
1. Review the final state of all files
2. Check that API calls use new structure
3. Verify new features are present
4. Ensure no broken references
5. Run verification script

**Success criteria:**
- Code is syntactically correct
- Dependencies are consistent
- All features present
- No merge artifacts remain
- Tests pass

## Verification

```bash
./verify.sh
```

Expected output:
```
✓ Repository initialized
✓ Merge was attempted
✓ All conflicts resolved
✓ API refactoring preserved
✓ Team B features preserved
✓ Code structure is consistent
✓ No conflict markers remain
All checks passed! (7/7)
```

## Reflection Questions

1. **Why resolve in dependency order?**
   - What happens if you resolve consumers before the API?

2. **How do you preserve both changes?**
   - What's your strategy when both sides are "right"?

3. **How do you verify correctness?**
   - What can go wrong in complex merges?

4. **When would you ask for help?**
   - What makes a conflict too complex to resolve alone?

## Understanding Complex Conflicts

### Dependency-Based Resolution Strategy

**Wrong approach:**
Resolve conflicts file-by-file in arbitrary order

**Right approach:**
1. Identify dependency relationships
2. Resolve foundation/core modules first
3. Then resolve dependent modules
4. Verify consistency across all files

### Conflict Patterns

**Structural conflicts:** Different code organization
- Usually take the refactored version
- Update all consumers to match

**Feature conflicts:** Both added different features
- Keep both features
- Ensure they work with the chosen structure

**Dependency conflicts:** One change requires another
- Resolve dependencies first
- Then update consumers

### Testing Strategy

After resolving complex conflicts:
1. **Visual inspection:** No conflict markers
2. **Syntax check:** Code is valid
3. **Dependency check:** All imports/calls match
4. **Functional check:** Features work
5. **Automated tests:** Run test suite

## CloudStream Conventions Reinforced

**Complex Conflict Resolution:**
1. Don't panic - systematic approach wins
2. Understand what each team changed and why
3. Resolve in dependency order
4. Preserve all intentional changes from both sides
5. Test thoroughly after resolution
6. Document resolution decisions in merge commit

**When Conflicts Are Too Complex:**
- Involve both original authors
- Pair program the resolution
- Consider breaking into smaller merges
- Document tricky decisions

**Merge Commit Messages:**
```
Merge branch 'team-b/new-features' into team-a/api-refactor

Resolved conflicts in 4 files:
- api.js: Used refactored API structure
- config.js: Updated to new API, kept Team B config additions
- service.js: Migrated to new API pattern, preserved new methods
- app.js: Updated initialization to new API

All features from both teams preserved and tested.
```

## Resources

- [Git Visual Guide: Conflict Resolution](../../../git-visual-guide.html#conflicts)
- [Official Git Docs: git-merge](https://git-scm.com/docs/git-merge)

## Need Help?

**Note:** Tier 3 exercises don't include hints. You're expected to:
- Apply systematic conflict resolution skills
- Understand code dependencies
- Test your resolutions thoroughly
- Build professional merge conflict expertise

This is the culmination of your Git training.

## Next Steps

**Congratulations!** You've completed all 15 exercises across all 3 tiers!

You now have professional-level Git skills covering:
- ✅ Fundamentals (init, commit, branch, merge)
- ✅ Collaboration (conflicts, stash, undo, rebase)
- ✅ Advanced (interactive rebase, reflog, cherry-pick, complex conflicts)

## What's Next?

1. **Review any exercises where you struggled**
2. **Practice these skills in real projects**
3. **Share your knowledge with teammates**
4. **Continue learning advanced Git topics**

## [Return to Main README →](../../../README.md)

---

**Final Pro Tip:** Complex conflicts are where Git mastery shines. At CloudStream, we value developers who can systematically resolve conflicts while preserving everyone's work. You now have those skills. Use them to keep your team productive and your codebase healthy.

**🎉 You've completed the CloudStream Git Training! 🎉**
