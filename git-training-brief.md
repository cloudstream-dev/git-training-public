# CloudStream Git Training Repository - Project Brief

## Project Context

CloudStream Software (Zoho consultancy, 3 partners) needs a Git training system that serves dual purposes:
1. **Employee onboarding** - Self-paced learning for new hires
2. **Hiring assessment** - Timed coding challenge for candidates

## What Already Exists

A consolidated visual guide HTML file (`git-visual-guide.html`) covering:
- Three Areas (working dir → staging → repo)
- Branch pointers with Mermaid gitGraph diagrams
- Merge types (fast-forward vs three-way)
- Conflict resolution steps
- Remote sync commands
- CloudStream workflow (feature branch model)
- Claude Code integration basics

**Assessment:** The visual guide is solid B+/A- reference material, but lacks hands-on exercises needed for top 1% training.

## What We're Building

A GitHub repository (`git-training`) with:

### Structure
```
cloudstream-git-training/
├── README.md                 # Landing page, getting started
├── ASSESSMENT.md             # For hiring - rubric, time limits
├── exercises/
│   ├── tier-1-fundamentals/  # ~2 hours, basics
│   │   ├── 01-first-repo/
│   │   │   ├── README.md     # Instructions
│   │   │   ├── setup.sh      # Creates exercise state
│   │   │   ├── verify.sh     # Validates completion
│   │   │   └── hints.md      # Optional help (onboarding only)
│   │   ├── 02-staging-area/
│   │   ├── 03-basic-branching/
│   │   ├── 04-simple-merge/
│   │   ├── 05-remote-basics/
│   │   └── 06-pr-workflow/
│   ├── tier-2-collaboration/ # ~3 hours, team workflows
│   │   ├── 07-merge-conflict/
│   │   ├── 08-branch-from-branch/
│   │   ├── 09-stash-basics/
│   │   ├── 10-undo-mistakes/
│   │   └── 11-rebase-basics/
│   └── tier-3-advanced/      # ~2 hours, recovery skills
│       ├── 12-interactive-rebase/
│       ├── 13-reflog-recovery/
│       ├── 14-cherry-pick/
│       └── 15-complex-conflict/
├── reviewer-guide/
│   ├── how-to-verify.md      # Manual verification steps
│   ├── rubric.md             # Scoring criteria
│   └── common-issues.md      # What to look for
└── solutions/                # Reference (access-controlled)
```

### Technical Requirements

1. **No GitHub Actions** - Manual review only for now
2. **Bash scripts** for setup and verification
3. **Same exercises** for both onboarding and assessment (differentiate by time/support)
4. **Tiered difficulty** - Fundamentals → Collaboration → Advanced
5. **Self-contained exercises** - Each folder works independently

### Exercise Design Pattern

Each exercise follows this pattern:

**setup.sh** - Creates the exact Git state needed:
```bash
#!/bin/bash
# Example: merge conflict setup
rm -rf exercise && mkdir exercise && cd exercise
git init
echo "original" > file.txt
git add . && git commit -m "Initial commit"
git checkout -b feature
echo "feature change" > file.txt
git commit -am "Feature work"
git checkout main
echo "main change" > file.txt
git commit -am "Main work"
echo "Ready! Now merge 'feature' into 'main' and resolve the conflict."
```

**verify.sh** - Checks completion:
```bash
#!/bin/bash
# Check no conflict markers remain
if grep -rq "<<<<<<" .; then
    echo "❌ FAIL: Conflict markers still present"
    exit 1
fi
# Check merge commit exists
if git log --oneline | grep -q "Merge"; then
    echo "✅ PASS: Merge completed"
else
    echo "❌ FAIL: No merge commit found"
    exit 1
fi
```

### CloudStream Conventions to Enforce

**Branch naming:**
- `feature/description`
- `bugfix/description`
- `hotfix/description`

**Commit format:**
```
type(scope): short description

Optional body explaining why.
```
Types: `feat`, `fix`, `docs`, `style`, `refactor`, `test`, `chore`

### Verification Criteria (Manual Review)

| Criterion | Weight | What to Check |
|-----------|--------|---------------|
| Commit quality | 25% | Atomic, clear messages, proper format |
| Branch hygiene | 20% | Proper naming, clean history |
| Conflict resolution | 20% | No markers, correct content |
| Workflow adherence | 20% | PR process, push/pull sequence |
| Communication | 15% | PR descriptions, clarity |

### Usage Workflows

**Onboarding:**
1. New hire forks repo
2. Works through tiers at own pace
3. Can use hints.md files
4. Opens PRs for mentor review
5. Mentor provides feedback using rubric

**Hiring Assessment:**
1. Candidate forks repo
2. 2-3 hour time limit
3. Complete Tier 1 + selected Tier 2 exercises
4. No hints access
5. Submit via PR
6. Reviewer runs verify.sh + manual rubric evaluation

## Deliverables Needed

1. Complete folder structure with all files
2. All 15 exercise README.md files with clear instructions
3. All 15 setup.sh scripts that create proper Git states
4. All 15 verify.sh scripts for validation
5. Hints files for Tier 1 and 2 exercises
6. Main README.md (professional landing page)
7. ASSESSMENT.md (hiring challenge instructions)
8. Reviewer guide with verification commands
9. Scoring rubric

## Quality Bar

- Top 1% professional training material
- Clear, concise instructions (no fluff)
- Scripts must work on macOS and Linux
- Exercises must force deliberate practice (no shortcuts)
- Verification must catch common mistakes

## Brand

- Company: CloudStream Software
- Style: Professional, developer-focused, minimal
- No emojis in scripts (fine in docs sparingly)
