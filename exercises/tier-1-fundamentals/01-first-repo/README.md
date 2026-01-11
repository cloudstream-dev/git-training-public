# Exercise 01: Your First Git Repository

## Learning Objectives

By completing this exercise, you will:
- Initialize a Git repository from scratch
- Configure Git with your identity
- Create commits with meaningful, well-formatted messages
- Understand commits as snapshots of your project

## Scenario

You're starting a new project at CloudStream and need to set up version control. Before writing any code, you'll initialize Git, configure it with your identity, and make your first commits documenting the project setup.

This mirrors the real-world workflow of starting any new repository at CloudStream.

## Prerequisites

- Git 2.23+ installed
- Bash shell available
- Text editor of your choice
- Understanding of basic command-line navigation

## Setup

Run the setup script to create your exercise environment:

```bash
cd exercises/tier-1-fundamentals/01-first-repo
./setup.sh
```

This will create an `exercise-work/` directory with a basic project structure.

## Your Task

Complete the following tasks in order. Each task includes success criteria so you know when it's done correctly.

### Task 1: Initialize the Repository

Initialize a Git repository in the `exercise-work/` directory.

**Steps:**
1. Navigate into the `exercise-work/` directory
2. Initialize a new Git repository

**Success criteria:**
- A `.git` directory exists in `exercise-work/`
- Running `git status` shows you're on a branch (likely `main` or `master`)

### Task 2: Configure Your Identity

Configure Git with your name and email. Use your actual information (not placeholders).

**Steps:**
1. Set your user name
2. Set your user email
3. Verify the configuration was saved

**Success criteria:**
- `git config user.name` returns your actual name
- `git config user.email` returns your actual email
- These should be set locally for this repository

### Task 3: Create Your First Commit

Create a README.md file describing this project and make your first commit.

**Steps:**
1. Create a `README.md` file with project information
2. Include at minimum: project name, purpose, and your name as author
3. Stage the file
4. Create a commit with a properly formatted message

**Success criteria:**
- `README.md` exists with meaningful content (at least 3 lines)
- File is committed (not just staged)
- Commit message follows CloudStream format: `type(scope): description`
- Example: `docs(readme): add initial project documentation`

### Task 4: Add Project Structure

Create a basic project structure with a few files and commit the changes.

**Steps:**
1. Create a `src/` directory with a `main.js` file
2. Add some basic content to `main.js` (a simple function or comment is fine)
3. Create a `config/` directory with a `settings.json` file
4. Add some basic JSON content to `settings.json`
5. Stage all new files
6. Create a second commit with a proper message

**Success criteria:**
- Directory structure exists: `src/main.js` and `config/settings.json`
- Both files have content (not empty)
- Changes are committed
- Commit message follows CloudStream format
- Example: `chore(setup): add initial project structure`

### Task 5: Document Your Work

Update the README.md with additional information and commit the change.

**Steps:**
1. Edit `README.md` to add a "Setup Instructions" section
2. Include at least 2-3 setup steps (can be simple like "install dependencies")
3. Stage the modified file
4. Create a third commit

**Success criteria:**
- `README.md` now contains a "Setup Instructions" section
- Changes are committed (not just staged)
- Commit message follows CloudStream format
- Example: `docs(readme): add setup instructions`

### Task 6: Review Your History

View your commit history to verify all commits are present and well-formatted.

**Steps:**
1. Use `git log` to view your commit history
2. Verify you have at least 3 commits
3. Verify all commit messages follow CloudStream conventions

**Success criteria:**
- At least 3 commits exist
- Each commit message starts with a type: `docs`, `chore`, `feat`, `fix`, etc.
- Messages are descriptive (not "initial commit", "update", or "wip")
- Your configured name and email appear as the author

## Verification

Once you've completed all tasks, return to this directory and run:

```bash
./verify.sh
```

The verification script will check:
- Repository is initialized
- Git is configured with your identity
- At least 3 commits exist
- Commit messages follow CloudStream format
- Required files and structure exist

**Expected output:**
```
Verifying Exercise 01: Your First Git Repository

✓ Git repository initialized
✓ User name configured
✓ User email configured
✓ At least 3 commits exist
✓ Commit messages follow conventions
✓ README.md exists with content
✓ Project structure created
All checks passed! (7/7)

Exercise complete. Continue to Exercise 02.
```

## Reflection Questions

After completing this exercise, consider:

1. **Why does Git need your name and email?**
   - Think about collaboration and commit attribution

2. **What makes a good commit message?**
   - How does `feat(auth): add login function` compare to "fixed stuff"?

3. **Why make multiple commits instead of one large commit?**
   - What are the benefits of atomic, focused commits?

4. **When would you use `docs` vs `feat` vs `chore` as the commit type?**
   - Real examples from your work experience

## CloudStream Conventions Reinforced

This exercise introduces CloudStream's commit message format:

```
type(scope): short description

Optional longer explanation.
```

**Common types:**
- `feat` - New feature
- `fix` - Bug fix
- `docs` - Documentation
- `chore` - Maintenance tasks
- `style` - Formatting
- `refactor` - Code restructuring
- `test` - Test changes

**Scope** is optional but encouraged (e.g., `auth`, `database`, `readme`).

## Resources

- [Git Visual Guide: Three Areas](../../../git-visual-guide.html#three-areas)
- [Official Git Docs: git-init](https://git-scm.com/docs/git-init)
- [Official Git Docs: git-commit](https://git-scm.com/docs/git-commit)
- [Official Git Docs: git-config](https://git-scm.com/docs/git-config)

## Need Help?

- **Stuck?** Check [hints.md](hints.md) for progressive guidance
- **Employees:** Ask your mentor
- **Candidates:** Review the Git Visual Guide and official docs (hints not allowed)

## Next Exercise

Once verify.sh passes, continue to:

**[Exercise 02: Understanding the Staging Area →](../02-staging-area/)**

---

**Pro Tip:** The habits you build in this first exercise (clear commit messages, atomic commits, proper Git configuration) will serve you throughout your career. Take the time to do it right!
