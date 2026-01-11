# Reviewer Guide

## Purpose

This guide helps mentors and hiring reviewers evaluate Git training submissions consistently and fairly. Whether you're reviewing an employee's onboarding progress or a candidate's assessment, use these resources to provide constructive feedback.

## Contents

- **[rubric.md](rubric.md)** - Scoring criteria for assessments
- **[how-to-verify.md](how-to-verify.md)** - Manual verification process
- **[common-issues.md](common-issues.md)** - Patterns to watch for

## Two Review Contexts

### Employee Onboarding

**Goal:** Deep learning and skill development

**Approach:**
- Review is iterative and educational
- Focus on understanding, not just completion
- Provide detailed feedback and explanations
- Encourage questions and discussion
- No time pressure
- Hints and mentor support available

**What to check:**
- Do verify.sh scripts pass?
- Does the learner understand WHY, not just HOW?
- Are they developing good habits?
- Can they explain their decisions?

**Feedback style:**
- Encouraging and detailed
- Explain the reasoning behind best practices
- Suggest improvements with examples
- Celebrate progress

### Hiring Assessment

**Goal:** Validate proficiency level

**Approach:**
- Single-pass evaluation
- Objective scoring against rubric
- Time-bound completion
- No hints or external help
- Pass/fail with specific feedback

**What to check:**
- All required exercises completed
- verify.sh scripts pass
- Code quality and conventions followed
- Completed within time limit

**Feedback style:**
- Objective and specific
- Reference rubric criteria
- Highlight strengths and areas for growth
- Clear pass/fail determination

## Quick Start for Reviewers

### For Employee Onboarding Review

1. Ask learner to push their work to their fork
2. Clone their repository
3. Run through exercises they've completed
4. Check verify.sh results
5. Review commits and history
6. Schedule 1:1 to discuss:
   - What they learned
   - Challenges they faced
   - Questions they have
7. Provide encouraging, educational feedback

### For Hiring Assessment Review

1. Receive candidate's PR link
2. Clone their fork
3. Check submission time (within limit?)
4. Run all verify.sh scripts
5. Manual verification using [how-to-verify.md](how-to-verify.md)
6. Score using [rubric.md](rubric.md)
7. Check for [common-issues.md](common-issues.md)
8. Provide objective feedback
9. Make hiring recommendation

## Principles for Fair Review

1. **Consistency** - Use the rubric for all candidates
2. **Objectivity** - Score based on criteria, not gut feeling
3. **Documentation** - Record scores and reasoning
4. **Transparency** - Candidates should understand why they scored as they did
5. **Growth mindset** - Focus on potential, not just current skill

## Time Investment

**Employee review:** 30-45 minutes per learner per tier
**Hiring assessment:** 20-30 minutes per candidate

## Red Flags

Watch for signs of:
- Copy-pasted solutions (all exercises perfect immediately)
- AI-generated content (overly perfect, verbose)
- Not following instructions (missed requirements)
- Poor understanding (passes verify.sh but can't explain)

## When to Escalate

**For employees:**
- Learner is stuck and frustrated after multiple attempts
- Fundamental misunderstandings about Git concepts
- Needs additional resources or different teaching approach

**For candidates:**
- Suspected integrity issues (copying, AI use beyond allowed)
- Edge cases not covered by rubric
- Exceptional performance warranting discussion
- Very close pass/fail decision

## Reviewer Checklist

Before marking a review complete:

- [ ] All verify.sh scripts checked
- [ ] Manual verification completed
- [ ] Rubric scores recorded
- [ ] Feedback drafted (specific and actionable)
- [ ] Common issues noted
- [ ] Overall recommendation determined
- [ ] Learner/candidate notified of results

## Resources for Reviewers

- [Git Visual Guide](../git-visual-guide.html) - Same reference learners use
- [ASSESSMENT.md](../ASSESSMENT.md) - Hiring assessment rules
- Solutions directory (access controlled) - Reference implementations

## Questions?

**For employee onboarding:** Coordinate with the training program lead
**For hiring assessments:** Contact the hiring manager

---

**Remember:** Your review impacts someone's learning journey or career opportunity. Be fair, consistent, and constructive.
