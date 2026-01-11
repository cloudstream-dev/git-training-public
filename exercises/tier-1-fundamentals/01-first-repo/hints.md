# Hints for Exercise 01: Your First Git Repository

## General Approach

This exercise is about establishing good Git habits from the start. Focus on:
1. Proper Git configuration (your identity)
2. Clear, descriptive commit messages
3. Atomic commits (each commit does one thing)

Remember: The goal isn't just to pass verify.sh, but to understand WHY each step matters.

## Common Issues

### "I don't know where to start"

Start by reading the Git Visual Guide section on [Git's Three Areas](../../../git-visual-guide.html#three-areas) to understand the basic workflow. Then follow the tasks in order - they build on each other.

### "My verify.sh says commit messages don't follow conventions"

CloudStream uses a specific format: `type(scope): description`

Examples:
- `docs(readme): add project overview`
- `feat(auth): add login function`
- `fix(database): correct connection timeout`

NOT like this:
- `update` (too vague)
- `initial commit` (not descriptive)
- `Fixed stuff` (doesn't follow format)

### "I'm not sure what to put in README.md"

Include basic project information:
- Project name
- Brief description of what it does
- Your name as author
- Setup instructions (can be simple)

This is a practice exercise, so the content doesn't need to be elaborate - just meaningful.

## Progressive Hints

### Hint 1: Initializing the Repository (Vague)

Git needs to create a special directory to track your project's history. There's a command that sets this up. Check the Git documentation for commands that "initialize" repositories.

### Hint 2: Configuring Your Identity (More Specific)

Git needs to know who is making each commit for attribution and accountability. There's a `git config` command that sets user information. You'll need to set both your name and email address.

Think about: Why might Git need this information when you're working with a team?

### Hint 3: Creating Commits (Near-Solution)

The basic workflow is:
1. Make changes to files
2. Tell Git which changes to include (staging)
3. Create a commit with a message

There are two main commands involved: one for staging (`git add`) and one for committing (`git commit`). The commit command needs a message flag.

### Hint 4: Commit Message Format (Almost Complete)

CloudStream's commit format has three parts:

1. **Type** - What kind of change: `docs`, `feat`, `fix`, `chore`, etc.
2. **Scope** (optional but good practice) - What area: `readme`, `config`, `auth`
3. **Description** - What you did: "add initial project documentation"

Put together: `docs(readme): add initial project documentation`

For your commits in this exercise:
- First commit (README): `docs(readme): add initial project documentation`
- Second commit (structure): `chore(setup): add initial project structure`
- Third commit (update README): `docs(readme): add setup instructions`

## Still Stuck?

### Task 1: Initializing the Repository

<details>
<summary>Click to reveal specific commands (try yourself first!)</summary>

```bash
cd exercise-work
git init
```

Verify it worked:
```bash
ls -la  # You should see a .git directory
git status  # Should show you're on a branch
```
</details>

### Task 2: Configuring Your Identity

<details>
<summary>Click to reveal specific commands (try yourself first!)</summary>

```bash
git config user.name "Your Actual Name"
git config user.email "your.email@example.com"
```

Verify it worked:
```bash
git config user.name  # Should show your name
git config user.email  # Should show your email
```
</details>

### Task 3: Creating Your First Commit

<details>
<summary>Click to reveal specific commands (try yourself first!)</summary>

```bash
# Create the README
echo "# My Project" > README.md
echo "This is my first Git project at CloudStream." >> README.md
echo "Author: Your Name" >> README.md

# Stage the file
git add README.md

# Create the commit
git commit -m "docs(readme): add initial project documentation"

# Verify
git log  # Should show your commit
```
</details>

### Task 4: Adding Project Structure

<details>
<summary>Click to reveal specific commands (try yourself first!)</summary>

```bash
# Create directories and files
mkdir src
echo "// Main application file" > src/main.js
echo "function hello() { return 'Hello CloudStream'; }" >> src/main.js

mkdir config
echo '{"environment": "development"}' > config/settings.json

# Stage all new files
git add src/ config/

# Commit
git commit -m "chore(setup): add initial project structure"
```
</details>

### Task 5: Updating README

<details>
<summary>Click to reveal specific commands (try yourself first!)</summary>

```bash
# Add to README
echo "" >> README.md
echo "## Setup Instructions" >> README.md
echo "1. Clone this repository" >> README.md
echo "2. Install dependencies" >> README.md
echo "3. Run the application" >> README.md

# Stage and commit
git add README.md
git commit -m "docs(readme): add setup instructions"
```
</details>

## Understanding Check

Before moving on, make sure you can answer:

1. **What does `git init` do?**
   - Creates a `.git` directory that stores all your repository's history and metadata

2. **Why configure user.name and user.email?**
   - So Git knows who made each commit - essential for collaboration and accountability

3. **What's the difference between staging and committing?**
   - Staging (`git add`) selects which changes to include in the next commit
   - Committing (`git commit`) creates a snapshot of the staged changes

4. **Why follow a commit message convention?**
   - Makes history readable and searchable
   - Team members can quickly understand what each commit does
   - Enables automated tools (changelog generation, semantic versioning)

## Resources

- [Git Visual Guide: Three Areas](../../../git-visual-guide.html#three-areas)
- [Pro Git Book: Getting Started](https://git-scm.com/book/en/v2/Getting-Started-First-Time-Git-Setup)
- [Conventional Commits](https://www.conventionalcommits.org/) - Industry standard for commit messages

## Remember

The struggle is where the learning happens. Try to solve as much as you can before checking these hints. The skills you build now - clear commits, proper configuration, good habits - will serve you throughout your career at CloudStream and beyond.
