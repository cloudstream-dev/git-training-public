# Git Training Exercises

## Overview

This directory contains 15 hands-on exercises organized into 3 progressive tiers. Each exercise builds on previous knowledge and includes automated setup, clear instructions, and verification scripts.

## Learning Path

### Tier 1: Fundamentals
**Time:** ~2 hours | **Focus:** Core Git operations

Master the essential Git skills you'll use every day:

1. **[01-first-repo](tier-1-fundamentals/01-first-repo/)** - Initialize repositories, make commits, configure Git
   - Core concepts: Repository initialization, staging, committing
   - Real-world use: Starting new projects, making your first contributions

2. **[02-staging-area](tier-1-fundamentals/02-staging-area/)** - Understand working directory vs staging area
   - Core concepts: Selective staging, commit composition
   - Real-world use: Creating focused, atomic commits

3. **[03-basic-branching](tier-1-fundamentals/03-basic-branching/)** - Create and switch between branches
   - Core concepts: Branch creation, branch switching, branch isolation
   - Real-world use: Feature development, parallel work streams

4. **[04-simple-merge](tier-1-fundamentals/04-simple-merge/)** - Fast-forward merges
   - Core concepts: Linear history, fast-forward merges, branch cleanup
   - Real-world use: Merging completed features back to main

5. **[05-remote-basics](tier-1-fundamentals/05-remote-basics/)** - Clone, push, pull with remotes
   - Core concepts: Remote repositories, push/pull, tracking branches
   - Real-world use: Collaborating via GitHub, syncing work

6. **[06-pr-workflow](tier-1-fundamentals/06-pr-workflow/)** - Complete pull request workflow
   - Core concepts: PR creation, branch pushing, code review preparation
   - Real-world use: Standard CloudStream contribution process

**Completion Criteria:**
You've mastered Tier 1 when you can:
- [ ] Create repositories and make well-formatted commits without reference
- [ ] Stage specific changes and compose atomic commits
- [ ] Create properly named branches following CloudStream conventions
- [ ] Merge branches and maintain clean history
- [ ] Push/pull to remotes and keep local/remote in sync
- [ ] Prepare branches for pull request review

---

### Tier 2: Collaboration
**Time:** ~3 hours | **Focus:** Team workflows and conflict resolution

Learn to work effectively in team environments:

7. **[07-merge-conflict](tier-2-collaboration/07-merge-conflict/)** - Resolve merge conflicts
   - Core concepts: Three-way merges, conflict markers, conflict resolution
   - Real-world use: Integrating divergent work from multiple developers

8. **[08-branch-from-branch](tier-2-collaboration/08-branch-from-branch/)** - Feature dependencies
   - Core concepts: Branch hierarchies, dependent features, work isolation
   - Real-world use: Building features that depend on unreleased work

9. **[09-stash-basics](tier-2-collaboration/09-stash-basics/)** - Save work in progress
   - Core concepts: Stashing, context switching, stash application
   - Real-world use: Switching tasks urgently, handling interruptions

10. **[10-undo-mistakes](tier-2-collaboration/10-undo-mistakes/)** - Correct errors safely
    - Core concepts: Amend, reset, revert, history correction
    - Real-world use: Fixing commit mistakes before pushing

11. **[11-rebase-basics](tier-2-collaboration/11-rebase-basics/)** - Maintain linear history
    - Core concepts: Rebasing, replay commits, merge vs rebase
    - Real-world use: Keeping feature branches up-to-date with main

**Completion Criteria:**
You've mastered Tier 2 when you can:
- [ ] Recognize and resolve merge conflicts confidently
- [ ] Manage complex branch dependencies
- [ ] Use stash effectively for context switching
- [ ] Safely undo mistakes without losing work
- [ ] Rebase feature branches onto updated main
- [ ] Choose appropriate strategies for different team scenarios

---

### Tier 3: Advanced
**Time:** ~2 hours | **Focus:** Advanced techniques and recovery

Master sophisticated Git operations for complex scenarios:

12. **[12-interactive-rebase](tier-3-advanced/12-interactive-rebase/)** - Rewrite history
    - Core concepts: Interactive rebase, squashing, reordering commits
    - Real-world use: Cleaning up commit history before PR merge

13. **[13-reflog-recovery](tier-3-advanced/13-reflog-recovery/)** - Recover "lost" commits
    - Core concepts: Reflog, commit recovery, Git's safety mechanisms
    - Real-world use: Recovering from hard resets or lost branches

14. **[14-cherry-pick](tier-3-advanced/14-cherry-pick/)** - Selectively apply commits
    - Core concepts: Cherry-picking, commit copying, selective integration
    - Real-world use: Applying hotfixes, selective backporting

15. **[15-complex-conflict](tier-3-advanced/15-complex-conflict/)** - Multi-file conflict resolution
    - Core concepts: Systematic conflict resolution, dependency management
    - Real-world use: Large merges with interconnected changes

**Completion Criteria:**
You've mastered Tier 3 when you can:
- [ ] Use interactive rebase to craft clean commit history
- [ ] Recover from seemingly catastrophic Git mistakes
- [ ] Selectively apply changes across branches
- [ ] Systematically resolve complex, multi-file conflicts
- [ ] Maintain code functionality throughout conflict resolution

---

## How to Use These Exercises

### For Self-Paced Learning (Employees)

1. **Start at Tier 1, Exercise 01** - Even if you have Git experience, start here to learn CloudStream conventions

2. **Complete exercises in order** - Each builds on previous concepts

3. **Use available resources:**
   - Exercise instructions (README.md in each exercise)
   - Hints files (hints.md) - progressive help without giving away solutions
   - [Git Visual Guide](../git-visual-guide.html) - comprehensive reference
   - Your assigned mentor - ask questions!

4. **Take your time** - Understand deeply rather than rushing through

5. **Verify your work** - Run `./verify.sh` and ensure you understand why checks pass

### For Timed Assessment (Candidates)

1. **Read [ASSESSMENT.md](../ASSESSMENT.md)** first for complete rules

2. **Complete required exercises** within the time limit:
   - All of Tier 1 (6 exercises)
   - Selected Tier 2 exercises (specified by interviewer)

3. **No hints allowed** - Do not access hints.md files

4. **Run verify.sh** for every exercise before moving on

5. **Manage your time** - Don't get stuck on one exercise

## Exercise Structure

Every exercise follows the same pattern:

```
0N-exercise-name/
├── README.md       # Instructions, learning objectives, tasks
├── setup.sh        # Creates the Git state for the exercise
├── verify.sh       # Validates your solution
└── hints.md        # Progressive hints (Tier 1-2 only, not for assessments)
```

### Typical Workflow

```bash
# Navigate to exercise
cd tier-1-fundamentals/01-first-repo

# Read instructions
cat README.md

# Run setup to create exercise environment
./setup.sh

# Complete the tasks (see README.md)
# ... your work here ...

# Verify your solution
./verify.sh

# If checks pass, move to next exercise
# If checks fail, review errors and try again
```

## Getting Help

### For Employees

- **Check hints.md** - Progressive hints that guide without giving away solutions
- **Review Git Visual Guide** - Comprehensive diagrams and explanations
- **Ask your mentor** - That's what they're here for!
- **Re-read instructions** - Often the answer is in the details

### For Candidates

- **Git documentation** - Official docs are allowed
- **Git Visual Guide** - Reference material in this repository
- **Your notes** - Prior knowledge is welcome
- **Do your best** - Understanding requirements is part of the assessment

## Hints and Solutions

### Hints (Tier 1-2 for onboarding only)

Each Tier 1 and Tier 2 exercise includes a hints.md file with 4 levels of progressive help:

1. **Hint 1:** Vague - points you in the right direction
2. **Hint 2:** More specific - conceptual approach
3. **Hint 3:** Near-solution - requires you to synthesize
4. **Hint 4:** Almost complete - last resort

**Important:** Try to solve exercises yourself before checking hints. The struggle is where learning happens!

### Solutions (Access Controlled)

Reference solutions are available in the [solutions/](../solutions/) directory, but access may be restricted depending on your role.

## Time Estimates

These are approximate times for someone new to Git:

- **Tier 1:** 2 hours (20 minutes per exercise)
- **Tier 2:** 3 hours (35 minutes per exercise)
- **Tier 3:** 2 hours (30 minutes per exercise)

**Total:** 7-8 hours for complete mastery

If you have Git experience, you may complete tiers faster. Take the time you need to truly understand each concept.

## Success Indicators

You're ready to move to the next tier when:

1. **All verify.sh scripts pass** without errors
2. **You understand why** each step works, not just that it works
3. **You can explain** the concepts to someone else
4. **You complete exercises** without constantly referring to hints or docs

## CloudStream Conventions

All exercises reinforce these standards:

**Branch Naming:**
- `feature/description` - New features
- `bugfix/description` - Bug fixes
- `hotfix/description` - Urgent production fixes

**Commit Messages:**
```
type(scope): short description

Optional longer explanation of why this change was needed.
```

**Commit Types:**
- `feat` - New feature
- `fix` - Bug fix
- `docs` - Documentation changes
- `style` - Formatting changes
- `refactor` - Code refactoring
- `test` - Test changes
- `chore` - Build/tooling changes

## Common Issues

### "setup.sh won't run"

Make sure the script is executable:
```bash
chmod +x setup.sh
./setup.sh
```

### "verify.sh fails but I think I did it right"

- Read the error message carefully - it tells you what's wrong
- Check for typos in branch names, commit messages
- Ensure you completed ALL steps in the README.md
- Run `git status` to see your current state

### "I'm stuck and hints aren't helping"

For employees: Ask your mentor - that's what they're there for!
For candidates: Do your best with your current understanding - demonstrating problem-solving approach is valuable.

## Ready to Begin?

Start your Git training journey:

**[Begin Tier 1: Exercise 01 - Your First Repository →](tier-1-fundamentals/01-first-repo/)**

---

**CloudStream Software** | Building Zoho Excellence Through Strong Fundamentals
