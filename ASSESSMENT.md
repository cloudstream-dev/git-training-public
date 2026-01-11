# Git Training Assessment

## Overview

This is a timed practical assessment designed to evaluate Git proficiency for CloudStream Software engineering positions. You will complete hands-on exercises demonstrating your ability to work with Git in real-world scenarios.

## Assessment Rules

### Time Limit

**You have 2-3 hours to complete this assessment** (the exact time will be specified by your interviewer).

- Start timer when you begin Exercise 01
- Complete all required exercises before time expires
- Late submissions will not be accepted

### Required Exercises

You must complete:

1. **All of Tier 1** (6 exercises)
   - 01-first-repo
   - 02-staging-area
   - 03-basic-branching
   - 04-simple-merge
   - 05-remote-basics
   - 06-pr-workflow

2. **Selected Tier 2 exercises** (will be specified by your interviewer)
   - Typically 2-3 exercises from Tier 2

### Allowed Resources

You **MAY use:**
- Official Git documentation ([git-scm.com](https://git-scm.com/docs))
- The git-visual-guide.html file in this repository
- Your personal notes from previous Git experience
- `git --help` commands

You **MAY NOT use:**
- AI assistants (ChatGPT, Claude, GitHub Copilot, etc.)
- Stack Overflow or other Q&A sites
- Hints.md files in exercise directories
- Communication with others during the assessment
- Previously completed solutions from this repository

### Integrity

This assessment operates on an honor system. Using prohibited resources:
- Undermines the validity of the assessment
- Prevents us from identifying your actual skill level
- Could result in disqualification from the hiring process

## Setup Instructions

### 1. Fork the Repository

Fork this repository to your personal GitHub account:

```bash
# On GitHub.com, click "Fork" button on cloudstream-dev/git-training
```

### 2. Clone Your Fork

```bash
git clone https://github.com/YOUR-USERNAME/git-training.git
cd git-training
```

### 3. Verify Prerequisites

```bash
git --version  # Should be 2.23 or higher
bash --version # Should be 4.0 or higher
```

### 4. Start Timer

Note your start time and begin with Tier 1, Exercise 01.

## Working Through Exercises

For each exercise:

1. **Navigate to the exercise directory**
   ```bash
   cd exercises/tier-1-fundamentals/01-first-repo
   ```

2. **Read the README.md** - Don't skip this! It contains important instructions.

3. **Run the setup script**
   ```bash
   ./setup.sh
   ```

4. **Complete the tasks** described in the README.md

5. **Verify your work**
   ```bash
   ./verify.sh
   ```

   The verify script must pass (exit code 0) for the exercise to be considered complete.

6. **Commit your work to your fork**
   ```bash
   git add .
   git commit -m "Complete Exercise 01"
   git push origin main
   ```

## Submission

When you've completed all required exercises:

### 1. Ensure All Verification Scripts Pass

Run verify.sh for every required exercise and confirm they all pass:

```bash
# Example for Exercise 01
cd exercises/tier-1-fundamentals/01-first-repo
./verify.sh  # Should show "All checks passed!"
```

### 2. Push All Work to Your Fork

```bash
# From the root of the repository
git push origin main
```

### 3. Create a Pull Request

1. Go to your fork on GitHub
2. Click "Pull requests" → "New pull request"
3. Set base repository to `cloudstream-dev/git-training` and base branch to `main`
4. Set head repository to your fork and compare branch to `main`
5. Click "Create pull request"
6. Title: `Git Assessment - [Your Name]`
7. In the description, include:
   - Your name
   - Assessment start time
   - Assessment end time
   - List of completed exercises
   - Any issues encountered

### 4. Submit PR Link

Email your hiring coordinator with:
- Link to your pull request
- Completion time
- Any feedback about the assessment

## Evaluation Criteria

Your submission will be evaluated based on the following rubric:

| Criterion | Weight | What We Check |
|-----------|--------|---------------|
| **Correctness** | 40% | All verify.sh scripts pass, no conflicts/errors, tasks completed correctly |
| **Commit Quality** | 25% | Atomic commits, clear messages following CloudStream format, appropriate commit types |
| **Branch Hygiene** | 20% | Proper naming conventions (feature/*, bugfix/*), clean history, no unnecessary branches |
| **Time Management** | 15% | Completed required exercises within time limit |

### Correctness (40%)

- All required exercises have passing verify.sh results
- No conflict markers left in files
- No uncommitted changes or dirty working directory
- Tasks completed as specified in instructions

### Commit Quality (25%)

Each commit should follow CloudStream conventions:

```
type(scope): short description

Optional body explaining why.
```

**Good examples:**
```
feat(user): add login functionality
fix(merge): resolve conflict in config.txt
docs(readme): update setup instructions
```

**Poor examples:**
```
update          # Too vague
wip             # Work-in-progress commits should be squashed
asdf            # Meaningless
fixed it        # Doesn't follow format
```

### Branch Hygiene (20%)

- Branch names follow convention: `feature/`, `bugfix/`, `hotfix/`
- Clean history without unnecessary merge commits
- Deleted branches after merging (when instructed)
- No leftover experimental branches

### Time Management (15%)

- All required exercises completed within time limit
- Quality maintained despite time pressure
- Efficient workflow demonstrated

## Grading Workflow

### For Reviewers

CloudStream reviewers can evaluate submissions using automated or manual grading workflows.

#### Automated Grading (Recommended)

Use the automated grading script for consistent, fast evaluation:

```bash
# Clone the git-training repository (not the candidate's fork)
git clone https://github.com/cloudstream-dev/git-training.git
cd git-training

# Grade a candidate's submission
./tools/grade-submission.sh https://github.com/candidate/git-training

# Or grade a local clone
./tools/grade-submission.sh /path/to/candidate/git-training
```

The script will:
- ✅ Run all required exercise verifications
- ✅ Check commit message quality
- ✅ Verify branch naming conventions
- ✅ Calculate rubric-based score (0-100)
- ✅ Generate detailed report in `reports/`

Example output:
```
============================================
GRADING REPORT: candidate-name
============================================

Tier 1 Exercises:
  ✅ 01-first-repo: PASS (all checks passed)
  ✅ 02-staging-area: PASS (all checks passed)
  ❌ 03-basic-branching: FAIL (branch naming incorrect)
  ...

Correctness Score: 32/40
Commit Quality Score: 21/25
Branch Hygiene Score: 16/20
Time Management Score: 15/15

TOTAL SCORE: 84/100 (PASS - threshold 70)
============================================
```

**Batch grading multiple candidates:**
```bash
# Create a file with submission URLs (one per line)
echo "https://github.com/candidate1/git-training" > submissions.txt
echo "https://github.com/candidate2/git-training" >> submissions.txt

# Run batch grading
./tools/batch-grade.sh submissions.txt
```

#### Manual Grading

For manual evaluation without automated scripts:

1. Clone candidate's repository
2. Run `./verify.sh` for each required exercise
3. Check commit history: `git log --oneline --all`
4. Check branch names: `git branch -a`
5. Score using rubric weights (Correctness 40%, Commit Quality 25%, Branch Hygiene 20%, Time 15%)
6. Document feedback

**Note:** All scripts are tested on macOS, Linux, and Windows (Git Bash).

For detailed grading instructions, see [GETTING_STARTED.md - For Reviewers](GETTING_STARTED.md#for-reviewers-grading-submissions).

## What Happens Next

### Review Timeline

We will review your submission within 2-3 business days.

### Possible Outcomes

1. **Pass** - Move forward to next interview round
2. **Pass with notes** - Move forward, with feedback for improvement
3. **Not pass** - Feedback provided, potential to resubmit after study period

### Feedback

Regardless of outcome, you'll receive:
- Specific feedback on commit quality and approach
- Areas of strength and areas for improvement
- Resources for continued learning (if applicable)

## Questions During Assessment

### Technical Issues Only

If you encounter technical problems (setup script errors, permission issues, etc.):
- Email your hiring coordinator immediately
- Include error message and steps to reproduce
- Continue with other exercises while waiting for response

### Clarification Requests

The exercise instructions are intentionally comprehensive. If something is unclear:
- Re-read the instructions carefully
- Check the git-visual-guide.html
- Consult official Git documentation
- Do your best with your understanding

We cannot provide clarification on exercise requirements during the assessment, as understanding requirements is part of the evaluation.

## Tips for Success

1. **Read instructions carefully** - Every detail matters
2. **Run verify.sh frequently** - Catch mistakes early
3. **Follow CloudStream conventions** - Branch naming and commit format
4. **Commit often** - Atomic commits are better than large ones
5. **Manage your time** - Don't get stuck on one exercise
6. **Stay calm** - You've got this!

## Good Luck!

This assessment is designed to be challenging but fair. It reflects the actual Git skills you'll use daily at CloudStream. Take a deep breath, manage your time wisely, and demonstrate what you know.

We're excited to see your work!

---

**CloudStream Software** | Zoho Consulting Excellence
