
# Git and GitHub for DevOps Engineers

## 1. Introduction

Git is a distributed version control system used to track code changes.

GitHub is a cloud-based platform used to host Git repositories and collaborate with developers.

## 2. Git vs GitHub

| Git | GitHub |
|---|---|
| Version control tool | Code hosting platform |
| Works locally | Works online |
| Tracks changes | Hosts repositories |
| Supports branching | Supports pull requests |

## 3. Essential Git Commands

```bash
# Check Git version
git --version

# Configure username
git config --global user.name "Niraj Kumar"

# Configure email
git config --global user.email "your-email@example.com"

# Initialize repository
git init

# Check repository status
git status

# Stage changes
git add .

# Commit changes
git commit -m "Initial commit"

# View commit history
git log --oneline

# Clone repository
git clone <repository-url>

# Upload commits
git push

# Download and integrate changes
git pull
```

## 4. Git Workflow

1. Create or modify files.
2. Check changes using `git status`.
3. Stage changes using `git add`.
4. Commit changes using `git commit`.
5. Push commits to GitHub using `git push`.

## 5. Why Git is Important in DevOps

- Version control for application code.
- Collaboration between development teams.
- Tracking configuration changes.
- Managing infrastructure as code.
- Integrating Git with CI/CD pipelines.

## 6. Interview Questions

**Q1. What is Git?**

Git is a distributed version control system.

**Q2. What is GitHub?**

GitHub is an online platform for hosting and collaborating on Git repositories.

**Q3. What is a Git repository?**

A repository stores project files and their version history.

**Q4. What is the difference between git add and git commit?**

`git add` stages changes, while `git commit` saves staged changes in the repository history.

**Q5. Which command displays commit history?**

`git log --oneline`
