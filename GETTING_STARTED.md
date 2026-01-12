# Getting Started with CloudStream Git Training

Welcome to the CloudStream Git Training repository! This guide will help you get started whether you're an employee learning Git or a reviewer grading submissions.

---

## For Employees: Learning Git

### Prerequisites

Before you begin, ensure you have:

- **Git 2.23+** installed on your system
- **Bash shell** (included with Git on all platforms)
- **Text editor** (VS Code, Sublime Text, Vim, etc.)
- **GitHub account** (for exercises involving remotes)

### Platform-Specific Installation

#### macOS

```bash
# Using Homebrew (recommended)
brew install git

# Or download installer from:
# https://git-scm.com/download/mac
```

Verify installation:
```bash
git --version
# Should show 2.23 or higher
```

#### Linux

**Ubuntu/Debian:**
```bash
sudo apt update
sudo apt install git
```

**RHEL/CentOS/Fedora:**
```bash
sudo yum install git
# or
sudo dnf install git
```

Verify installation:
```bash
git --version
# Should show 2.23 or higher
```

#### Windows

1. Download **Git for Windows** from: https://git-scm.com/download/win
2. Run the installer (use default options)
3. Git Bash will be installed automatically

Verify installation (in Git Bash):
```bash
git --version
# Should show 2.23 or higher
```

### Initial Setup

Configure Git with your identity:

```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@cloudstream.com"
```

### How to Use This Repository

#### 1. Clone the Repository

```bash
git clone https://github.com/cloudstream-dev/git-training.git
cd git-training
```

#### 2. Start with Tier 1

Begin with the first exercise:

```bash
cd exercises/tier-1-fundamentals/01-first-repo
```

#### 3. Run the Setup Script

Each exercise has a setup script that creates the exercise environment:

```bash
./setup.sh
```

This creates an `exercise-work` directory with the starting state for the exercise.

#### 4. Work on the Exercise

1. Read the exercise README.md for instructions
2. Complete the tasks in the `exercise-work` directory
3. Use Git commands as directed
4. Refer to hints.md if you get stuck (Tier 1-2 only)

#### 5. Verify Your Work

When you think you're done, run the verification script:

```bash
./verify.sh
```

This checks your work against the exercise requirements. Keep working until all checks pass!

#### 6. Move to the Next Exercise

Once verification passes, proceed to the next exercise in sequence.

### Learning Path

**Tier 1: Fundamentals** (6 exercises, ~3-4 hours)
- Master core Git concepts: init, add, commit, branch, merge, remotes

**Tier 2: Collaboration** (5 exercises, ~3-4 hours)
- Learn team workflows: conflicts, stashing, undoing mistakes, rebasing

**Tier 3: Advanced** (4 exercises, ~2-3 hours)
- Advanced techniques: interactive rebase, reflog, cherry-pick, complex conflicts

### When You're Stuck

1. **Check hints.md** - Tier 1 and 2 exercises include progressive hints
2. **Review the Git Visual Guide** - Open `git-visual-guide.html` in your browser
3. **Use Git's built-in help** - `git <command> --help`
4. **Ask your mentor** - CloudStream employees have access to mentorship
5. **Experiment safely** - The exercise-work directory is disposable; you can always re-run `./setup.sh`

### Troubleshooting Common Issues

#### "setup.sh: Permission denied"
Make the script executable:
```bash
chmod +x setup.sh
./setup.sh
```

#### "verify.sh fails immediately"
Ensure you ran setup.sh first:
```bash
./setup.sh   # Creates exercise-work directory
./verify.sh  # Now this should work
```

#### "Command not found: git"
Git is not installed or not in your PATH:
- **Windows:** Restart Git Bash after installation
- **macOS/Linux:** Run the installation commands in Platform-Specific Installation section above

#### "Exercise work directory not found"
You may be in the wrong directory. Each exercise should be run from its own folder:
```bash
cd exercises/tier-1-fundamentals/01-first-repo
./setup.sh
```

#### "Colors not displaying correctly"
Your terminal may not support ANSI colors. This doesn't affect functionality - only visual output. You can enable plain text mode:
```bash
export GIT_TRAINING_PLAIN_MODE=1
./verify.sh
```

#### "Git version is too old"
Some exercises require Git 2.23+. Check your version:
```bash
git --version
```
If older than 2.23, update Git using instructions in Platform-Specific Installation above.

#### "Verification fails but I think I'm right"
Read the error messages carefully - they explain what's expected. Common issues:
- **Commit message format:** Must be `type(scope): description` (e.g., `feat(auth): add login page`)
- **Branch naming:** Must use `feature/`, `bugfix/`, or `hotfix/` prefix
- **Uncommitted changes:** Run `git status` to check; commit or discard before verifying

#### "I broke everything, how do I start over?"
Simply re-run the setup script - it cleans up and recreates the exercise environment:
```bash
./setup.sh  # This resets to initial state
```

### Completion Criteria

You've successfully completed the training when:

- ✅ All required exercises pass verification (Tier 1: all 6, Tier 2: selected exercises)
- ✅ Commit messages follow CloudStream conventions: `type(scope): description`
- ✅ Branches use proper naming: `feature/`, `bugfix/`, `hotfix/`
- ✅ You can explain the Git concepts you've practiced

---

## For Reviewers: Grading Submissions

### Prerequisites

- **Git 2.23+** installed
- **Bash shell** available
- **Access to candidate repositories** (GitHub URLs or local clones)

### Quick Start: Grading a Submission

#### Option 1: Automated Grading (Recommended)

Use the automated grading script to evaluate a submission:

```bash
cd git-training
./tools/grade-submission.sh https://github.com/candidate/git-training-submission
```

This will:
1. Clone the repository
2. Run all required exercise verifications
3. Check commit message quality
4. Check branch naming conventions
5. Calculate a score based on the rubric
6. Generate a detailed report in `reports/`

Example output:
```
============================================
GRADING REPORT: candidate-name
Date: 2026-01-11
============================================

## Tier 1 Exercises (40 points - Correctness)

  ✅ 01-first-repo: PASS (all checks passed)
  ✅ 02-staging-area: PASS (all checks passed)
  ❌ 03-basic-branching: FAIL (branch naming incorrect)
  ...

Correctness Score: 32/40

## Commit Quality (25 points)

Total Commits: 18
Valid Format: 15
Invalid Format: 3

Commit Quality Score: 21/25

## Branch Hygiene (20 points)

Total Branches: 5
Valid Names: 4
Invalid Names: 1

Branch Hygiene Score: 16/20

## Time Management (15 points)

Score: 15/15

## FINAL RESULTS

Correctness:       32/40
Commit Quality:    21/25
Branch Hygiene:    16/20
Time Management:   15/15

============================================
TOTAL SCORE: 84/100 (PASS)
============================================
```

#### Option 2: Batch Grading Multiple Candidates

Create a text file with one submission per line:

```
# submissions.txt
https://github.com/candidate1/git-training-submission
https://github.com/candidate2/git-training-submission
/path/to/candidate3/local/repo
```

Run batch grading:

```bash
./tools/batch-grade.sh submissions.txt
```

This processes all submissions and generates individual reports plus a summary.

#### Option 3: Manual Grading

If you prefer to grade manually:

1. **Clone the candidate's repository:**
   ```bash
   git clone https://github.com/candidate/git-training-submission
   cd git-training-submission
   ```

2. **Run verify.sh for each required exercise:**
   ```bash
   cd exercises/tier-1-fundamentals/01-first-repo
   ./verify.sh
   ```

3. **Check commit history:**
   ```bash
   git log --oneline --all
   ```
   Verify messages follow `type(scope): description` format

4. **Check branch names:**
   ```bash
   git branch -a
   ```
   Verify names follow `feature/`, `bugfix/`, `hotfix/` conventions

5. **Score using the rubric** (see ASSESSMENT.md)

### Grading Rubric Overview

| Category | Points | Criteria |
|----------|--------|----------|
| **Correctness** | 40 | Exercise verify.sh scripts pass |
| **Commit Quality** | 25 | Messages follow conventions, atomic commits |
| **Branch Hygiene** | 20 | Proper naming, clean history |
| **Time Management** | 15 | Completed within recommended timeframe |
| **TOTAL** | 100 | Pass threshold: 70 |

See [ASSESSMENT.md](ASSESSMENT.md) for detailed rubric.

### Grading Script Options

The grading script supports several options:

```bash
# Custom output file
./tools/grade-submission.sh <repo> -o custom-report.txt

# Custom pass threshold
./tools/grade-submission.sh <repo> -t 80

# Show help
./tools/grade-submission.sh --help
```

### What to Document in Feedback

When providing feedback to candidates:

1. **Strengths** - What they did well
2. **Areas for improvement** - Specific issues found
3. **Score breakdown** - Points per category
4. **Pass/Fail decision** - With clear reasoning
5. **Next steps** - What they should work on

### Platform Compatibility

All scripts have been tested and work on:

- ✅ macOS 10.15+ (Catalina and newer)
- ✅ Linux (Ubuntu 20.04+, Debian, RHEL, CentOS)
- ✅ Windows (Git Bash from Git for Windows)

### Troubleshooting

**Grading script fails to clone repository:**
- Verify the GitHub URL is correct
- Ensure you have network access
- Check if repository is private (you may need access tokens)

**Verify scripts fail unexpectedly:**
- Ensure candidate completed exercises in their exercise directories
- Check that all required files exist
- Verify Git version is 2.23+

**Colors not displaying correctly:**
- Older terminals may not support ANSI colors
- This doesn't affect functionality, only visual output

---

## Additional Resources

- **[Git Visual Guide](git-visual-guide.html)** - Visual explanations of Git concepts
- **[Exercise Overview](exercises/README.md)** - Complete list of all exercises
- **[Assessment Guide](ASSESSMENT.md)** - Detailed grading criteria
- **[Solutions](solutions/README.md)** - Reference implementations (reviewers/employees only)

---

## Getting Help

### For Employees
- Ask your mentor or training coordinator
- Review the Git Visual Guide
- Check exercise hints (Tier 1-2)

### For Reviewers
- Contact training coordinator for scoring questions
- Refer to ASSESSMENT.md for rubric clarifications
- Report issues at: https://github.com/cloudstream-dev/git-training/issues

---

**CloudStream Software** | Professional Git Training Through Hands-On Practice
