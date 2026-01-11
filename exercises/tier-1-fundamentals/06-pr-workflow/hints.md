# Hints for Exercise 06: Pull Request Workflow

## General Approach

Pull requests are how teams collaborate on code. Before creating a PR, you need to:
1. Ensure your branch is pushed to the remote
2. Write a clear description of your changes
3. Verify everything follows conventions

The PR description is crucial - it's how reviewers understand what you changed and why.

## Common Issues

### "I don't know what to write in the PR description"

Think about what a reviewer needs to know:
- What problem does this solve?
- What approach did you take?
- How can they verify it works?

### "My PR description is too short"

If you can't write at least a few sentences, your PR might be unclear. Explain the WHY, not just the WHAT.

### "I'm not sure if my commits are good enough"

Check each commit message:
- Starts with type: `feat`, `fix`, `docs`, `style`, etc.
- Has scope (optional but good): `(dashboard)`, `(auth)`, etc.
- Clear description: "add dashboard rendering" not "update"

## Progressive Hints

### Hint 1: Pushing the Branch (Vague)

Before creating a PR, the branch must exist on the remote (GitHub/origin). You need to push it with tracking set up so the PR can reference it.

### Hint 2: PR Description Content (More Specific)

A good PR description has three key sections:
1. **Summary** - What and why (context for reviewers)
2. **Changes** - Specific modifications (helps reviewers know what to look for)
3. **Testing** - How you verified it works (builds confidence)

### Hint 3: CloudStream Format (Near-Solution)

Create a file called `PR-DESCRIPTION.md` with this structure:

```markdown
## Summary
[Explain what this PR does and why it's needed]

## Changes
- [List specific changes]
- [One bullet per major change]

## Testing
[How did you test this?]
- [ ] Manual testing
- [ ] Unit tests
- [ ] Integration tests
```

### Hint 4: Complete Workflow (Almost Complete)

**Switch to feature branch:**
```bash
git switch feature/user-dashboard
```

**Push to remote:**
```bash
git push -u origin feature/user-dashboard
```

**Create PR description:**
```bash
cat > PR-DESCRIPTION.md << 'EOF'
## Summary
This PR adds a user dashboard feature that displays personalized user information and statistics. This addresses the need for users to see their account overview at a glance.

## Changes
- Add dashboard.js with rendering function for user dashboard
- Add dashboard.css with styling for dashboard layout
- Update README.md to document new dashboard feature

## Testing
- [ ] Manual testing: Verified dashboard renders with test user data
- [ ] Styling: Confirmed layout works on desktop and mobile
- [ ] Documentation: Checked README accurately describes features

## Screenshots/Demo
N/A - Backend functionality, no UI changes in this phase

## Checklist
- [x] Code follows CloudStream style guide
- [x] Commits follow conventional format
- [x] Branch name follows conventions (feature/user-dashboard)
- [x] Documentation updated
EOF
```

**Verify everything:**
```bash
git log --oneline  # Check commit messages
git status  # Should be clean
git branch -vv  # Verify tracking
```

## Writing Good PR Descriptions

### What makes a good PR description?

**Good:**
> "This PR adds user dashboard functionality. Users need a centralized view of their account statistics. I've implemented a renderDashboard function that takes user data and generates the dashboard HTML, along with CSS styling for the layout. Tested with sample users."

**Bad:**
> "Added dashboard"

**Why?** The good description explains:
- WHAT was added (dashboard functionality)
- WHY it's needed (users need centralized view)
- HOW it works (renderDashboard function)
- Verification (tested with sample users)

### Common PR Description Mistakes

1. **Too vague:** "Updated files"
2. **No context:** "Fixed bug" (which bug? how?)
3. **Missing testing:** How do I know it works?
4. **No checklist:** Did you run tests? Update docs?

### Real-World Example

```markdown
## Summary
Adds authentication middleware to protect API routes. Currently, any user can access all endpoints without logging in, which is a security risk. This middleware verifies JWT tokens before allowing access to protected routes.

## Changes
- Add auth.middleware.js with token verification logic
- Update routes.js to apply middleware to protected endpoints
- Add tests for authentication flow
- Update API documentation with auth requirements

## Testing
- [x] Unit tests: All auth middleware tests pass
- [x] Integration tests: Protected routes reject unauthorized requests
- [x] Manual testing: Verified login flow works end-to-end
- [x] Edge cases: Tested expired tokens, malformed tokens

## Security Considerations
- Tokens expire after 1 hour
- Refresh tokens stored securely
- No sensitive data in JWT payload

## Breaking Changes
None - existing authenticated users will continue to work

## Screenshots/Demo
N/A - Backend changes only
```

## PR Workflow at CloudStream

1. **Create feature branch** from main
2. **Develop feature** with good commits
3. **Push branch** to GitHub
4. **Write PR description** explaining changes
5. **Create PR** on GitHub
6. **Address review feedback**
7. **Merge** when approved

## Useful Commands

```bash
# Push branch with tracking
git push -u origin feature/user-dashboard

# Check if branch is pushed
git branch -vv

# See commits that will be in PR
git log origin/main..HEAD --oneline

# Check for uncommitted changes
git status

# Verify branch name
git branch --show-current
```

## Verification Checklist

Before submitting a PR:

- [ ] Branch name follows convention (feature/*, bugfix/*, hotfix/*)
- [ ] All commits follow CloudStream format
- [ ] Branch pushed to remote with tracking
- [ ] PR description file exists (PR-DESCRIPTION.md)
- [ ] Description includes: Summary, Changes, Testing
- [ ] No uncommitted changes (git status clean)
- [ ] You can explain every change you made

## Resources

- [Git Visual Guide: CloudStream Workflow](../../../git-visual-guide.html#workflow)
- [How to Write a Good PR](https://github.blog/2015-01-21-how-to-write-the-perfect-pull-request/)

## Key Takeaway

Pull requests are about communication, not just code. A well-written PR description shows you understand:
- The problem you're solving
- Your approach to solving it
- How you verified it works
- How it fits into the bigger picture

This makes code review faster, catches bugs earlier, and helps your team learn from your work.
