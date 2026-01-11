# CloudStream Git Training

> Professional Git training for CloudStream Software employees and candidates

## Overview

This repository provides hands-on Git training through 15 progressive exercises designed to build real-world proficiency. Each exercise includes automated setup scripts, verification tools, and clear success criteria to ensure you master Git workflows used daily at CloudStream.

**✅ All Tiers (1-3) Complete and Production Ready** | **✅ Cross-Platform Compatible** (macOS, Linux, Windows)

## Getting Started

**New to this repository?** Start here:

- **Employees:** Follow the [Getting Started Guide](GETTING_STARTED.md) to install prerequisites and begin learning
- **Candidates:** Review the [Assessment Instructions](ASSESSMENT.md) for your timed challenge
- **Reviewers:** See the [Grading Guide](GETTING_STARTED.md#for-reviewers-grading-submissions) for evaluation workflow

### Platform Compatibility

All scripts are tested and fully compatible with:

| Platform | Status | Requirements | Notes |
|----------|--------|--------------|-------|
| **macOS 10.15+** | ✅ Tested | Git 2.23+, Bash | Catalina and newer |
| **Linux** | ✅ Tested | Git 2.23+, Bash | Ubuntu 20.04+, Debian, RHEL, CentOS |
| **Windows** | ✅ Tested | Git Bash (from Git for Windows) | Use Git Bash terminal |

**Installation help:** See [GETTING_STARTED.md](GETTING_STARTED.md#platform-specific-installation) for detailed platform setup instructions.

## For New Employees

Welcome to CloudStream! This self-paced learning path will take you from Git basics to advanced workflows.

- Complete all 3 tiers at your own pace
- Hints available for Tier 1 & 2 exercises
- Mentor support throughout your learning journey
- Estimated completion: 7-8 hours total

**[Start Learning →](exercises/)**

## For Candidates

This repository doubles as a practical assessment for evaluating Git proficiency during the hiring process.

- Timed assessment: 2-3 hours
- Complete Tier 1 (all 6 exercises) + selected Tier 2 exercises
- Automated verification with manual review

**[View Assessment Instructions →](ASSESSMENT.md)**

## Prerequisites

Before starting, ensure you have:

- **Git 2.23+** installed ([download](https://git-scm.com/downloads))
- **Bash shell** (macOS/Linux native, or Git Bash for Windows)
- **Text editor** of your choice
- **GitHub account** (for PR workflow exercises)

Verify your setup:

```bash
git --version  # Should show 2.23 or higher
bash --version # Confirms bash is available
```

## Quick Start

1. **Clone this repository**
   ```bash
   git clone https://github.com/cloudstream-dev/git-training.git
   cd git-training
   ```

2. **Start with Tier 1**
   ```bash
   cd exercises/tier-1-fundamentals/01-first-repo
   ```

3. **Run the exercise setup**
   ```bash
   ./setup.sh
   ```

4. **Follow the instructions in the README.md**, then verify your work:
   ```bash
   ./verify.sh
   ```

## Repository Structure

```
git-training/
├── exercises/
│   ├── tier-1-fundamentals/    # Basic Git operations (~2 hours)
│   ├── tier-2-collaboration/   # Team workflows (~3 hours)
│   └── tier-3-advanced/        # Advanced techniques (~2 hours)
├── reviewer-guide/             # For mentors and hiring reviewers
├── solutions/                  # Reference implementations
├── git-visual-guide.html       # Comprehensive visual reference
└── ASSESSMENT.md               # Hiring challenge instructions
```

## Learning Path

### Tier 1: Fundamentals (~2 hours)
Master the core Git operations you'll use daily:
- Initializing repositories and making commits
- Understanding the staging area
- Creating and switching branches
- Merging branches
- Working with remotes
- Pull request workflow

### Tier 2: Collaboration (~3 hours)
Learn team workflows and conflict resolution:
- Resolving merge conflicts
- Branch-from-branch workflows
- Stashing work in progress
- Undoing mistakes safely
- Rebasing for linear history

### Tier 3: Advanced (~2 hours)
Master advanced techniques for complex scenarios:
- Interactive rebasing
- Recovering lost commits with reflog
- Cherry-picking specific changes
- Multi-file conflict resolution

## Learning Resources

- **[Git Visual Guide](git-visual-guide.html)** - Interactive diagrams and comprehensive reference material covering Git's three areas, branch pointers, merge types, conflict resolution, and CloudStream's workflow conventions
- **[CloudStream Conventions](git-visual-guide.html#workflow)** - Branch naming standards and commit message format
- **[Reviewer Guide](reviewer-guide/)** - For mentors providing feedback and support

## CloudStream Git Conventions

All exercises reinforce CloudStream's Git standards:

**Branch Naming:**
- `feature/description` - New functionality
- `bugfix/description` - Bug fixes
- `hotfix/description` - Urgent production fixes

**Commit Format:**
```
type(scope): short description

Optional body explaining why the change was needed.
```

**Commit Types:** `feat`, `fix`, `docs`, `style`, `refactor`, `test`, `chore`

## Support

**For Employees:**
- Ask your assigned mentor for guidance
- Use hints.md files in each exercise
- Reference the git-visual-guide.html

**For Candidates:**
- Technical issues only: Contact your hiring coordinator
- Review ASSESSMENT.md for allowed resources

## Progress Tracking

Each tier includes a README with completion criteria. You've mastered a tier when you can independently perform all skills without referring to documentation.

---

**CloudStream Software** | Zoho Consulting Excellence
