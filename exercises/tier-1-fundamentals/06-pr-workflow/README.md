# Exercise 06: Pull Request Workflow

## Learning Objectives

By completing this exercise, you will:
- Prepare branches for pull request submission
- Write meaningful PR descriptions
- Follow CloudStream's PR workflow conventions
- Understand the complete feature development cycle

## Scenario

You've completed a feature and it's time to submit it for code review via a pull request (PR). You'll ensure your branch is properly named, commits are clean, and you've prepared a clear PR description explaining your changes.

This is the standard workflow for every feature at CloudStream - no code goes to main without a PR review.

## Prerequisites

- Completed Exercise 05
- Understand CloudStream's [PR Workflow](../../../git-visual-guide.html#workflow) from visual guide
- Familiarity with creating and pushing branches

## Setup

```bash
cd exercises/tier-1-fundamentals/06-pr-workflow
./setup.sh
```

Creates a repository with a remote and a feature branch ready for PR.

## Your Task

### Task 1: Review the Feature Branch

Understand what changes will be in the PR.

**Steps:**
1. Navigate to `exercise-work/`
2. Switch to the `feature/user-dashboard` branch
3. Review the commits and changes
4. Check that it follows conventions

**Success criteria:**
- On feature/user-dashboard branch
- Understand what changes were made
- Commits follow CloudStream format

### Task 2: Push the Feature Branch

Push your branch to the remote to prepare for PR.

**Steps:**
1. Push the feature branch to origin with tracking
2. Verify the push succeeded

**Success criteria:**
- Branch pushed to remote
- Tracking relationship established
- `origin/feature/user-dashboard` exists

### Task 3: Create a PR Description

Write a PR description following CloudStream's template.

**Steps:**
1. Create a file named `PR-DESCRIPTION.md` in the exercise-work directory
2. Include these sections:
   - **Summary:** What this PR does (2-3 sentences)
   - **Changes:** Bullet list of specific changes
   - **Testing:** How you verified it works
   - **Screenshots/Demo:** (if applicable, can note "N/A")

**Success criteria:**
- PR-DESCRIPTION.md exists
- Contains all required sections
- Clear, professional writing
- Explains WHY, not just WHAT

### Task 4: Final Pre-PR Checklist

Verify everything is ready for review.

**Steps:**
1. Ensure branch name follows conventions (feature/*)
2. Verify all commits have proper messages
3. Confirm branch is pushed
4. Check PR description is complete

**Success criteria:**
- Branch follows naming convention
- All commits well-formatted
- No uncommitted changes
- PR description is thorough

### Task 5: Simulate PR Submission

In a real scenario, you'd now create the PR on GitHub. For this exercise, we'll verify you've completed all prerequisite steps.

**Steps:**
1. Review your PR description one more time
2. Ensure branch is current with remote
3. Verify you'd be ready to click "Create Pull Request"

**Success criteria:**
- Everything is ready for PR submission
- You understand the full workflow
- Confident in your preparation

## Verification

```bash
./verify.sh
```

Expected output:
```
✓ Repository initialized
✓ Feature branch exists
✓ Branch name follows conventions
✓ Feature branch pushed to remote
✓ Branch tracks remote
✓ PR description file exists
✓ PR description has required sections
✓ Commits follow conventions
All checks passed! (8/8)
```

## Reflection Questions

1. **Why require pull requests instead of pushing directly to main?**
   - What risks does code review catch?

2. **What makes a good PR description?**
   - How much detail is enough?

3. **What should you check before submitting a PR?**
   - Tests? Linting? Commit messages?

4. **How does the PR workflow improve code quality?**
   - Think beyond just catching bugs

## CloudStream PR Template

Use this template for all PRs at CloudStream:

```markdown
## Summary
[2-3 sentences explaining what this PR does and why]

## Changes
- [Specific change 1]
- [Specific change 2]
- [Specific change 3]

## Testing
[How did you verify these changes work?]
- [ ] Manual testing in dev environment
- [ ] Unit tests pass
- [ ] Integration tests pass

## Screenshots/Demo
[If UI changes, include screenshots or video]
[Otherwise note: N/A]

## Checklist
- [ ] Code follows CloudStream style guide
- [ ] Commits follow conventional format
- [ ] Branch name follows conventions
- [ ] Tests added/updated
- [ ] Documentation updated (if needed)
```

## Resources

- [Git Visual Guide: CloudStream Workflow](../../../git-visual-guide.html#workflow)
- [GitHub Docs: About Pull Requests](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/about-pull-requests)

## Need Help?

- **Stuck?** Check [hints.md](hints.md)
- **Employees:** Ask your mentor about PR best practices
- **Candidates:** Review Git Visual Guide (hints not allowed)

## Next Steps

**Congratulations!** You've completed Tier 1: Fundamentals!

You now understand:
- Git basics (init, commit, config)
- Staging area and atomic commits
- Branching and merging
- Working with remotes
- Pull request workflow

**Ready for more?** Continue to:

**[Tier 2: Collaboration →](../../tier-2-collaboration/)**

---

**Pro Tip:** The best PRs are small, focused, and well-explained. Aim for PRs that can be reviewed in 15-30 minutes. Large PRs that mix multiple changes are hard to review and more likely to have bugs slip through.
