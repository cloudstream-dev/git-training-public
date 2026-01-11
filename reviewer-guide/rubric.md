# Assessment Rubric

## Purpose

This rubric ensures consistent, objective evaluation of Git training assessments for hiring candidates. All criteria align with [ASSESSMENT.md](../ASSESSMENT.md).

## Scoring Overview

| Criterion | Weight | Points | Description |
|-----------|--------|--------|-------------|
| Correctness | 40% | 40 | Exercises completed correctly, verify.sh passes |
| Commit Quality | 25% | 25 | Atomic commits, proper messages, conventions |
| Branch Hygiene | 20% | 20 | Naming conventions, clean history, no clutter |
| Time Management | 15% | 15 | Completed within time limit |
| **Total** | **100%** | **100** | |

## Passing Score

**70 points or higher** = Pass

- 90-100: Exceptional
- 80-89: Strong
- 70-79: Satisfactory
- Below 70: Not passing

## Detailed Criteria

### Correctness (40 points)

**Measures:** Technical accuracy and completion

| Score | Description |
|-------|-------------|
| 36-40 | All verify.sh scripts pass, no errors, all requirements met perfectly |
| 30-35 | Most verify.sh pass, minor issues present, core requirements met |
| 20-29 | Some verify.sh pass, several issues, partial completion |
| 10-19 | Few verify.sh pass, major issues, incomplete |
| 0-9 | Verify.sh scripts fail, significant incompletion |

**Check:**
- [ ] All required exercises attempted
- [ ] verify.sh scripts pass for each exercise
- [ ] No conflict markers in files
- [ ] No uncommitted changes (clean working directory)
- [ ] Files and structure match requirements
- [ ] Branches created as specified

**Deductions:**
- -2 points per failing verify.sh script
- -5 points for incomplete exercises
- -3 points for conflict markers remaining
- -2 points for uncommitted changes

---

### Commit Quality (25 points)

**Measures:** Professionalism and clarity of commit history

| Score | Description |
|-------|-------------|
| 23-25 | All commits perfect: atomic, clear messages, proper format |
| 19-22 | Most commits good, minor format issues, messages clear |
| 13-18 | Some commits good, format inconsistent, some vague messages |
| 7-12 | Many poor commits, wrong format, unclear messages |
| 0-6 | Commits unacceptable: "wip", "update", "asdf", no format |

**CloudStream Format:**
```
type(scope): description

Optional body
```

**Types:** feat, fix, docs, style, refactor, test, chore

**Check:**
- [ ] All commits follow format (type, optional scope, description)
- [ ] Commit types are appropriate (feat for features, fix for bugs, etc.)
- [ ] Messages are descriptive (not "update", "fix", "wip")
- [ ] Commits are atomic (one logical change each)
- [ ] No "fixup" commits (unless intentionally for demo)
- [ ] Commit history tells a story

**Deductions:**
- -2 points per commit not following format
- -3 points for commits like "wip", "asdf", "test"
- -2 points for non-atomic commits (mixing unrelated changes)
- -1 point per vague message ("update files", "changes")

**Examples:**

✅ **Good:**
```
feat(auth): add login function
fix(database): correct connection timeout
docs(readme): update installation instructions
```

❌ **Bad:**
```
update
fixed stuff
wip
changes
asdf
```

---

### Branch Hygiene (20 points)

**Measures:** Clean repository management

| Score | Description |
|-------|-------------|
| 18-20 | Perfect: proper naming, clean history, no clutter |
| 15-17 | Good: follows conventions, minor clutter |
| 10-14 | Acceptable: some naming issues, messy history |
| 5-9 | Poor: wrong naming, unnecessary branches |
| 0-4 | Unacceptable: no conventions followed |

**Check:**
- [ ] All branches follow CloudStream naming conventions
- [ ] feature/* for new functionality
- [ ] bugfix/* for bug fixes
- [ ] hotfix/* for urgent fixes
- [ ] Merged branches deleted (when appropriate)
- [ ] No unnecessary experimental branches
- [ ] Branch names are descriptive (not "test", "branch1")
- [ ] Clean history (no unnecessary merge commits when fast-forward possible)

**CloudStream Conventions:**
```
feature/user-authentication   ✅
bugfix/memory-leak            ✅
hotfix/security-patch         ✅
feature/newstuff              ❌ (too vague)
mybranch                      ❌ (no prefix)
test                          ❌ (not descriptive)
```

**Deductions:**
- -3 points per branch not following naming convention
- -2 points for undeleted merged branches
- -2 points for unnecessary branches
- -1 point for vague branch names

---

### Time Management (15 points)

**Measures:** Ability to complete work within constraints

| Score | Description |
|-------|-------------|
| 14-15 | Completed well within time, quality maintained |
| 11-13 | Completed within time limit |
| 6-10 | Completed slightly over time (< 15 min late) |
| 1-5 | Significantly over time (> 15 min late) |
| 0 | Did not complete or no time recorded |

**Check:**
- [ ] Submission timestamp within time limit
- [ ] All required exercises completed
- [ ] Quality not sacrificed for speed
- [ ] Evidence of efficient workflow

**Note:** Time limit is specified in ASSESSMENT.md (typically 2-3 hours).

---

## Scoring Process

### Step 1: Run All verify.sh Scripts

```bash
cd exercises/tier-1-fundamentals/01-first-repo
./verify.sh

cd ../02-staging-area
./verify.sh

# ... repeat for all required exercises
```

Record pass/fail for each.

### Step 2: Manual Verification

Follow [how-to-verify.md](how-to-verify.md) for detailed checks.

Review:
- Commit messages (format and content)
- Branch names (conventions)
- Git history (clean and logical)
- Overall code quality

### Step 3: Apply Rubric

Score each category using the criteria above.

### Step 4: Calculate Total

```
Total = Correctness + Commit Quality + Branch Hygiene + Time Management
```

### Step 5: Determine Pass/Fail

- **70+:** Pass
- **Below 70:** Not passing

## Example Scoring

**Candidate A:**

| Criterion | Score | Reasoning |
|-----------|-------|-----------|
| Correctness | 38/40 | One verify.sh failed (Ex 03), all others pass |
| Commit Quality | 20/25 | Good messages, but 3 don't follow format exactly |
| Branch Hygiene | 18/20 | Proper naming, one undeleted merged branch |
| Time Management | 13/15 | Completed in 2h 45m (within 3h limit) |
| **Total** | **89/100** | **Strong Pass** |

**Candidate B:**

| Criterion | Score | Reasoning |
|-----------|-------|-----------|
| Correctness | 30/40 | 2 verify.sh failed, some incomplete work |
| Commit Quality | 12/25 | Many commits like "update", "wip", poor format |
| Branch Hygiene | 10/20 | Some branches don't follow conventions |
| Time Management | 11/15 | Completed in 2h 50m |
| **Total** | **63/100** | **Not Passing** |

## Edge Cases

### What if candidate completes more than required?

Only score required exercises (Tier 1 + specified Tier 2). Extra work shows initiative but doesn't affect score.

### What if verify.sh passes but manual review shows issues?

Prioritize manual review. verify.sh catches technical issues, but doesn't evaluate quality. Adjust Correctness score if needed.

### What if timing is ambiguous?

Give benefit of the doubt if timestamp is unclear. Focus on quality over minor timing discrepancies.

### What if candidate asks clarifying questions during assessment?

Technical issues (setup problems): Allowed, doesn't affect score
Requirement clarifications: Not allowed per ASSESSMENT.md, but use judgment

## Inter-Rater Reliability

To ensure consistency:
- Calibrate with other reviewers on first few assessments
- Discuss borderline cases
- Document reasoning for scores
- Review edge cases together

## Feedback Template

After scoring, provide feedback using this template:

```markdown
## Assessment Results

**Overall Score:** XX/100 - [Pass/Not Passing]

### Strengths
- [Specific positive observations]
- [What they did well]

### Areas for Improvement

**Correctness (XX/40):**
- [Specific issues]

**Commit Quality (XX/25):**
- [Specific issues]

**Branch Hygiene (XX/20):**
- [Specific issues]

**Time Management (XX/15):**
- [Observations]

### Recommendations
- [Specific actionable advice]
- [Resources for improvement]

### Next Steps
[Pass: Next interview round | Not Pass: Study recommendations and potential resubmit]
```

## Questions or Concerns

If you're unsure about scoring:
1. Review the criteria again
2. Check [common-issues.md](common-issues.md) for patterns
3. Consult with another reviewer
4. Escalate to hiring manager if needed

---

**Remember:** This rubric ensures fair, objective assessment. Follow it consistently for all candidates.
