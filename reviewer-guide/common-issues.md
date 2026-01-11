# Common Issues and How to Address Them

## Purpose

This guide documents common patterns, mistakes, and issues seen during Git training reviews. Use it to:
- Identify recurring problems quickly
- Provide consistent feedback
- Spot red flags
- Guide educational interventions

## Issue Categories

- [Commit Message Problems](#commit-message-problems)
- [Branch Naming Issues](#branch-naming-issues)
- [Git Workflow Misunderstandings](#git-workflow-misunderstandings)
- [Technical Errors](#technical-errors)
- [Process Issues](#process-issues)
- [Red Flags](#red-flags)

---

## Commit Message Problems

### Issue: Vague Commit Messages

**Symptoms:**
```
update
changes
fix
stuff
test
wip
```

**Why it happens:**
- Lack of understanding about commit message purpose
- Rushing through exercises
- Copying bad examples from internet

**How to address:**
- Point to CloudStream format: `type(scope): description`
- Explain that messages are for future readers (including future self)
- Show good vs bad examples
- Practice writing descriptive messages

**Feedback example:**
> "Your commits like 'update' and 'fix' are too vague. Use CloudStream format: `feat(auth): add login function` or `fix(database): prevent timeout`. This helps team members understand what changed at a glance."

---

### Issue: Wrong Commit Type

**Symptoms:**
```
feat(auth): fix login bug          ❌ Should be "fix"
fix(docs): add readme              ❌ Should be "docs"
chore(app): add new user feature   ❌ Should be "feat"
```

**Why it happens:**
- Confusion about type definitions
- Not thinking about the nature of the change

**How to address:**
- Clarify type meanings:
  - `feat` = new functionality
  - `fix` = bug repair
  - `docs` = documentation only
  - `chore` = maintenance (build, config)
- Show decision tree for choosing types

**Feedback example:**
> "Commit 'feat(auth): fix login bug' should use type 'fix' since it's repairing existing functionality. 'feat' is for new features. Think: is this adding something new, or fixing something broken?"

---

### Issue: Non-Atomic Commits

**Symptoms:**
- One huge commit with many unrelated changes
- Commit adds feature + fixes bug + updates docs all together
- Can't describe commit in one sentence

**Why it happens:**
- Staging everything with `git add .`
- Not understanding atomic commit principle
- Working on multiple things before committing

**How to address:**
- Explain atomic commits = one logical change
- Teach selective staging
- Practice breaking work into commits

**Feedback example:**
> "Your commit changes 8 files across 3 different features. Break this into separate commits: one for the auth feature, one for the UI update, one for docs. Each commit should do one thing well."

---

## Branch Naming Issues

### Issue: No Prefix / Wrong Prefix

**Symptoms:**
```
mybranch               ❌ No prefix
user-login             ❌ No prefix
fix/new-feature        ❌ Wrong prefix (fix for feature)
feature-user-login     ❌ Hyphen instead of slash
```

**Why it happens:**
- Not reading naming conventions
- Copying patterns from other projects
- Confusion about when to use each prefix

**How to address:**
- Reinforce CloudStream conventions:
  - `feature/` for new functionality
  - `bugfix/` for bug fixes
  - `hotfix/` for urgent production fixes
- Explain the slash is important (organizes branches)

**Feedback example:**
> "Branch 'mybranch' should be 'feature/user-login' following CloudStream conventions. The prefix helps team members understand the purpose at a glance."

---

### Issue: Vague Branch Names

**Symptoms:**
```
feature/newstuff       ❌ What stuff?
feature/update         ❌ Update what?
feature/branch1        ❌ Not descriptive
feature/test           ❌ Is this a test or a feature?
```

**Why it happens:**
- Placeholder names that weren't updated
- Not thinking about clarity
- Rushed work

**How to address:**
- Branch names should describe the feature
- Good names: `feature/user-authentication`, `bugfix/memory-leak`, `hotfix/security-patch`
- Bad names: `feature/stuff`, `bugfix/fix`, `feature/new`

**Feedback example:**
> "Branch 'feature/newstuff' is too vague. Use 'feature/user-dashboard' or 'feature/api-integration' - something that tells readers what you're building."

---

## Git Workflow Misunderstandings

### Issue: Committing to Main Instead of Feature Branch

**Symptoms:**
- Feature work committed directly to main
- Main has more commits than expected
- Feature branch doesn't exist or is empty

**Why it happens:**
- Forgetting to create/switch to feature branch
- Not checking current branch before committing
- Misunderstanding branch workflow

**How to address:**
- Always check current branch: `git status` or `git branch`
- Create feature branch BEFORE starting work
- Use `git switch -c feature/name` pattern

**Feedback example:**
> "You committed your feature work to main instead of feature/user-login. Always check which branch you're on with `git status` before committing. Standard workflow: create feature branch → work → commit → merge to main."

---

### Issue: Not Deleting Merged Branches

**Symptoms:**
- Feature branches still exist after merge
- Cluttered branch list
- Confusion about what's merged vs in-progress

**Why it happens:**
- Not understanding branch is just a pointer
- Afraid of losing commits (they don't understand commits remain)
- Forgetting to clean up

**How to address:**
- Explain: commits are in main now, branch is just a label
- Show: `git branch -d` is safe (checks if merged)
- Teach the pattern: merge → verify → delete branch

**Feedback example:**
> "After merging feature/user-profile, you should delete it with `git branch -d feature/user-profile`. The commits are now in main - the branch name was just a pointer. This keeps the repository clean."

---

### Issue: Confused About Local vs Remote

**Symptoms:**
- Not pushing branches to remote
- Thinking push deleted local branch
- Not understanding tracking relationships

**Why it happens:**
- Abstract concept of remotes
- Terminology confusion (origin, main, origin/main)
- Not visualizing the connection

**How to address:**
- Draw diagram: local vs remote repositories
- Explain: local work → push → appears on remote
- Show: `git branch -a` to see both local and remote branches

**Feedback example:**
> "Your local branch feature/api exists, but you haven't pushed it to origin. Use `git push -u origin feature/api` to send it to GitHub. Local and remote are separate until you push/pull."

---

## Technical Errors

### Issue: Conflict Markers Left in Files

**Symptoms:**
```javascript
<<<<<<< HEAD
function old() {}
=======
function new() {}
>>>>>>> feature
```

**Why it happens:**
- Don't understand what conflict markers are
- Rushed through conflict resolution
- Didn't test after resolving

**How to address:**
- Explain what each marker means
- Show how to resolve: pick one, pick both, or write new code
- Always test and verify after resolving
- Search for markers: `grep -r "<<<<<" .`

**Feedback example:**
> "Exercise 07 has conflict markers still in the file. After resolving conflicts, you must remove ALL markers (<<<, ===, >>>) and ensure the code is correct. Always test after resolving conflicts."

---

### Issue: Uncommitted Changes

**Symptoms:**
- `git status` shows modified files
- Working directory not clean
- Work not saved in git history

**Why it happens:**
- Forgetting to commit
- Not understanding staging area
- Confusion about when to commit

**How to address:**
- Check `git status` frequently
- Commit early and often
- Working directory should be clean when done

**Feedback example:**
> "You have uncommitted changes in exercise-work/. Always commit your work with `git add` and `git commit`. Run `git status` to check - it should say 'working tree clean'."

---

### Issue: Pushing to Wrong Branch

**Symptoms:**
- Feature commits pushed to main
- Main branch has unexpected commits on remote
- Confusion about what's where

**Why it happens:**
- Not checking current branch before push
- Misunderstanding push behavior
- Wrong branch checked out

**How to address:**
- Always verify: `git branch` shows current branch
- Push pattern: `git push -u origin <current-branch>`
- Be explicit about what you're pushing where

**Feedback example:**
> "You pushed feature commits to origin/main instead of origin/feature/user-login. Always check your current branch before pushing. The command `git push` pushes the CURRENT branch."

---

## Process Issues

### Issue: All Work in One Bulk Commit

**Symptoms:**
- One commit at the very end
- Commit has 20+ file changes
- Timestamp shows all work pushed at once
- No commit history showing progression

**Why it happens:**
- Working without Git until the end
- Not understanding value of incremental commits
- Fear of "committing too often"

**How to address:**
- Commit after each meaningful change
- Think of commits as save points
- History should tell the story of development

**Feedback example:**
> "You have one commit with all changes. Instead, commit after each exercise or logical step. This creates a history showing your progress: init repo → add files → configure → etc. Commits are cheap - use them!"

---

### Issue: Not Following Instructions

**Symptoms:**
- Different file names than specified
- Skipped steps
- Wrong branch names
- Missing required sections

**Why it happens:**
- Skimming instructions
- Assuming they know what to do
- Rushing
- Not reading error messages

**How to address:**
- Emphasize reading carefully
- Each requirement has a purpose
- verify.sh checks exact requirements

**Feedback example:**
> "Exercise 06 requires a file named PR-DESCRIPTION.md, but you created PR-DESC.md. Follow instructions exactly - automation checks for specific names. Always read requirements carefully."

---

## Red Flags

### Red Flag: Perfect on First Try

**Symptoms:**
- All exercises perfect immediately
- No mistakes or learning curve
- Commit messages and code identical to solutions
- No evidence of iteration or problem-solving

**What it might indicate:**
- Copied solutions from somewhere
- AI-generated work
- Had someone else complete it
- Already very experienced (legitimate, but verify)

**How to investigate:**
- Ask them to explain their approach
- Request verbal walkthrough of a difficult exercise
- Compare commit timestamps (all at once = suspicious)
- Check for unnatural perfection

**Action:**
- For assessments: Note concern, may warrant follow-up interview question
- For onboarding: Good opportunity to discuss their prior experience

---

### Red Flag: AI-Generated Content

**Symptoms:**
- Overly verbose commit messages
- Perfect grammar but generic content
- Unusual phrasing (sounds like ChatGPT)
- Inconsistent style across exercises
- Too perfect, no natural human variation

**Example:**
```
feat(auth): implement comprehensive user authentication system utilizing industry-standard cryptographic practices

docs(readme): craft detailed documentation encompassing installation procedures, configuration parameters, and usage examples
```

**How to investigate:**
- Ask them to explain specific decisions
- Look for unnatural language patterns
- Check if depth of explanation varies (AI is consistently detailed)

**Action:**
- For assessments: This violates "no AI assistance" rule
- For onboarding: Discuss appropriate use of AI tools

---

### Red Flag: Timestamp Manipulation

**Symptoms:**
- All commits have same timestamp
- Timestamps don't match submission time
- Git history doesn't align with stated work time

**How to check:**
```bash
git log --format="%ai %s"
```

**What it might indicate:**
- Amended commits after the fact
- Reset and recommitted
- Manipulated git history

**Action:**
- Note discrepancy
- For assessments: May indicate integrity issue
- Could be legitimate (amended for typo fix)

---

## Providing Feedback

### For Each Issue

**Structure feedback as:**

1. **Identify the issue:** "In Exercise 03, your branch is named 'mybranch'..."
2. **Explain why it's a problem:** "...which doesn't follow CloudStream conventions."
3. **Show the correct approach:** "Branch names should be feature/description, like 'feature/user-login'."
4. **Explain the benefit:** "This helps team members understand the purpose at a glance."

### Tone Matters

**For onboarding (educational):**
- Encouraging and detailed
- Focus on learning
- "Great start! Let's improve..."
- Explain the "why" behind conventions

**For assessments (evaluative):**
- Professional and objective
- Focus on criteria
- "This doesn't meet requirement X because..."
- Reference rubric standards

---

## Pattern Recognition

If you see multiple issues from one category:
- **Many commit message problems:** Learner may need commit message workshop
- **Repeated branch issues:** May not understand branching concepts
- **Technical errors:** May need more Git fundamentals practice
- **Process issues:** May benefit from workflow walkthrough

Tailor feedback to address root cause, not just symptoms.

---

## Questions or New Issues?

If you encounter an issue not listed here:
1. Document it
2. Share with other reviewers
3. Update this guide
4. Consider adding to training if it's common

This guide grows with experience!
