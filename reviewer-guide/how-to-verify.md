# Manual Verification Process

## Overview

This guide provides step-by-step manual verification procedures to supplement automated verify.sh scripts. Use this when reviewing Git training submissions, especially for hiring assessments.

## Prerequisites

Before starting verification:

- [ ] Clone the learner's/candidate's repository
- [ ] Note the submission time (for assessments)
- [ ] Have the rubric ready for scoring
- [ ] Allocate 20-30 minutes for full review

## Verification Workflow

### Phase 1: Automated Checks (5-10 min)

Run all verify.sh scripts for completed exercises.

```bash
# Navigate to repository
cd git-training

# Run verification for each exercise
for ex in exercises/tier-1-fundamentals/*/; do
    echo "Verifying: $ex"
    cd "$ex"
    if [ -f "verify.sh" ]; then
        ./verify.sh
    fi
    cd - > /dev/null
done
```

**Record:** Which exercises pass/fail automated verification.

### Phase 2: Commit Quality Review (10 min)

#### Check Overall History

```bash
# View all commits
git log --oneline --all

# View detailed log
git log --all --graph --pretty=format:'%h %s'
```

#### Verify Commit Message Format

For each commit, check:

1. **Format compliance:**
   ```
   type(scope): description
   ```

   Valid types: `feat`, `fix`, `docs`, `style`, `refactor`, `test`, `chore`

2. **Description quality:**
   - Not vague ("update", "changes", "fix")
   - Describes WHAT changed
   - Ideally explains WHY

3. **Atomic commits:**
   ```bash
   # See what each commit changed
   git show <commit-hash>
   ```

   Each commit should represent one logical change.

**Examples:**

✅ **Good:**
```
feat(auth): add password reset function
fix(database): prevent connection timeout on slow networks
docs(readme): add installation instructions for Windows
```

❌ **Bad:**
```
update files
fixed stuff
wip - working on things
asdf
test
```

#### Check for Red Flags

```bash
# Look for "wip" or "fixup" commits
git log --oneline | grep -i "wip\|fixup\|temp\|test\|asdf"

# Check for default messages
git log --oneline | grep -i "initial commit\|merge branch"
```

### Phase 3: Branch Hygiene Review (5 min)

#### List All Branches

```bash
# Local branches
git branch

# All branches (including remote)
git branch -a

# Branches with details
git branch -vv
```

#### Verify Naming Conventions

Each branch should follow CloudStream conventions:

- `feature/description` - New features
- `bugfix/description` - Bug fixes
- `hotfix/description` - Urgent fixes

```bash
# Check branch names
git branch | grep -v "main" | while read branch; do
    if ! echo "$branch" | grep -Eq "^(feature|bugfix|hotfix)/"; then
        echo "WARNING: Branch '$branch' doesn't follow conventions"
    fi
done
```

#### Check for Branch Cleanup

```bash
# Merged branches that should be deleted
git branch --merged main | grep -v "main"
```

Branches merged to main should generally be deleted.

#### Verify Clean History

```bash
# Look for unnecessary merge commits
git log --oneline --merges

# Visualize branch structure
git log --all --graph --oneline --decorate
```

Fast-forward merges should not create merge commits (in Tier 1).

### Phase 4: Exercise-Specific Checks

#### Exercise 01: Your First Git Repository

```bash
cd exercises/tier-1-fundamentals/01-first-repo/exercise-work

# Check Git config
git config user.name    # Should not be "Your Name"
git config user.email   # Should not be "you@example.com"

# Check commits
git log --oneline | wc -l    # Should be at least 3

# Check files exist
ls -la README.md src/main.js config/settings.json
```

#### Exercise 02: Understanding the Staging Area

```bash
cd exercises/tier-1-fundamentals/02-staging-area/exercise-work

# Check for exactly 3 new commits (plus 1 initial = 4 total)
COMMITS=$(git log --oneline | wc -l)
if [ "$COMMITS" -eq 4 ]; then echo "✓ Correct commit count"; fi

# Verify commit order and types
git log --oneline -3 | head -n 1 | grep -q "docs" && echo "✓ Docs commit last"
git log --oneline -3 | tail -n 1 | grep -q "fix" && echo "✓ Fix commit first"
```

#### Exercise 03: Basic Branching

```bash
cd exercises/tier-1-fundamentals/03-basic-branching/exercise-work

# Check branch exists
git show-ref --verify refs/heads/feature/user-login

# Verify branch has commits
git log feature/user-login --oneline

# Verify main unchanged
MAIN_COMMITS=$(git rev-list --count main)
if [ "$MAIN_COMMITS" -eq 2 ]; then echo "✓ Main unchanged"; fi

# Check files exist on feature branch
git checkout feature/user-login
ls -la login.js auth.js
```

#### Exercise 04: Simple Merge

```bash
cd exercises/tier-1-fundamentals/04-simple-merge/exercise-work

# Verify merge was fast-forward (no merge commit)
if ! git log --oneline main | grep -q "Merge"; then
    echo "✓ Fast-forward merge (no merge commit)"
fi

# Verify branch deleted
if ! git branch | grep -q "feature/user-profile"; then
    echo "✓ Feature branch deleted"
fi

# Verify files exist on main
git checkout main
ls -la profile.js profile-update.js
```

#### Exercise 05: Remote Basics

```bash
cd exercises/tier-1-fundamentals/05-remote-basics/exercise-work

# Check remote configured
git remote -v | grep origin

# Verify branches pushed
git ls-remote origin main
git ls-remote origin feature/api-integration

# Check tracking
git branch -vv | grep "origin/"
```

#### Exercise 06: PR Workflow

```bash
cd exercises/tier-1-fundamentals/06-pr-workflow/exercise-work

# Verify branch pushed
git ls-remote origin feature/user-dashboard

# Check PR description exists
cat PR-DESCRIPTION.md

# Verify PR description has required sections
grep -i "summary" PR-DESCRIPTION.md
grep -i "changes" PR-DESCRIPTION.md
grep -i "testing" PR-DESCRIPTION.md
```

### Phase 5: Code Quality Spot Check (5 min)

While this training focuses on Git skills, quickly review:

#### File Content Quality

```bash
# Check that files have meaningful content (not just "test")
find exercises -name "*.js" -o -name "*.md" | while read file; do
    if [ -f "$file" ] && [ -s "$file" ]; then
        LINES=$(wc -l < "$file")
        if [ "$LINES" -lt 2 ]; then
            echo "WARNING: $file has minimal content"
        fi
    fi
done
```

#### No Leftover Artifacts

```bash
# Check for test files or artifacts
find . -name "*.tmp" -o -name "test*" -o -name "debug*"

# Check for uncommitted changes
git status --porcelain
```

Should be clean - no uncommitted changes in final submission.

## Verification Checklist

Use this checklist while reviewing:

### Automated Verification
- [ ] All required verify.sh scripts run
- [ ] Record which exercises pass/fail

### Commit Quality
- [ ] All commits follow format: type(scope): description
- [ ] No vague commits ("update", "wip", "fix")
- [ ] Commits are atomic (one change each)
- [ ] Commit types are appropriate

### Branch Hygiene
- [ ] All branches follow naming conventions
- [ ] Merged branches deleted (when appropriate)
- [ ] No unnecessary experimental branches
- [ ] Clean history (no unnecessary merges)

### Exercise Completion
- [ ] All required exercises attempted
- [ ] Files and structure match requirements
- [ ] Meaningful content (not just "test")
- [ ] No conflict markers remaining

### Overall Quality
- [ ] Working directory clean
- [ ] Git configured properly
- [ ] Professional appearance
- [ ] Evidence of understanding (not just copying)

## Red Flags

Watch for these warning signs:

### Integrity Concerns

❌ **Copy-pasted solutions:**
- All exercises perfect on first try
- Identical wording in PR descriptions
- No progression in commit message quality
- Too perfect (no natural mistakes)

❌ **AI-generated content:**
- Overly verbose commit messages
- Perfect grammar but generic content
- Inconsistent style across exercises
- PR descriptions sound like ChatGPT

### Technical Issues

❌ **Misunderstanding concepts:**
- verify.sh passes but clearly wrong approach
- Can't explain what they did
- Missing key files but verify somehow passes
- Unnecessary complexity

❌ **Shortcuts taken:**
- All commits in one bulk push
- Timestamps suggest rushed work
- Missing intermediate commits (jumped to final state)
- Branch names suggest multiple attempts ("test1", "test2")

## Documentation

Record your findings:

```markdown
## Review Notes: [Name]

**Date:** [Date]
**Submission Time:** [Time]
**Exercises Reviewed:** Tier 1: 01-06

### Automated Verification Results
- Ex 01: ✓ Pass
- Ex 02: ✓ Pass
- Ex 03: ✗ Fail (branch naming issue)
- Ex 04: ✓ Pass
- Ex 05: ✓ Pass
- Ex 06: ✓ Pass

### Manual Verification Findings

**Commit Quality:**
- Format: Mostly good, 3 commits don't follow convention
- Messages: Clear and descriptive
- Atomic: Yes, each commit is focused

**Branch Hygiene:**
- Naming: One branch "mybranch" doesn't follow convention
- Cleanup: Good, merged branches deleted
- History: Clean, appropriate merges

**Code Quality:**
- Files have meaningful content
- No artifacts or test files
- Working directory clean

### Concerns/Questions
- Ex 03 branch name needs fixing
- A few commit messages could be more specific

### Score (Rubric)
- Correctness: 35/40
- Commit Quality: 22/25
- Branch Hygiene: 17/20
- Time Management: 13/15
- **Total: 87/100 - Strong Pass**

### Recommendation
**Pass** - Strong Git fundamentals, minor formatting issues don't affect overall proficiency.
```

## After Verification

1. Complete rubric scoring
2. Draft feedback (specific and actionable)
3. Record decision (pass/not pass for assessments)
4. Schedule follow-up if needed
5. Notify learner/candidate of results

## Questions During Verification?

- Refer to [rubric.md](rubric.md) for scoring guidance
- Check [common-issues.md](common-issues.md) for patterns
- Consult with another reviewer if uncertain
- Escalate edge cases to hiring manager

---

**Remember:** Manual verification catches what automated checks miss. Take your time, be thorough, and be fair.
