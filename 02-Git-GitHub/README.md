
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




## 4. Pull Requests and Code Reviews

### What is a Pull Request?

A Pull Request (PR) is a GitHub feature that allows developers to propose changes from one branch into another branch.

### Pull Request Workflow

1. Create a feature branch.
2. Make code changes.
3. Commit changes.
4. Push the feature branch to GitHub.
5. Create a Pull Request.
6. Request a code review.
7. Address review comments.
8. Merge the Pull Request.

### Important Git Commands

```bash
# Create a feature branch
git switch -c feature-update

# Make changes and stage files
git add .

# Commit changes
git commit -m "Add feature update"

# Push feature branch
git push -u origin feature-update
```

### Code Review

Code review is the process of examining code changes before merging them into the main branch.

### Benefits of Pull Requests

- Better code quality.
- Team collaboration.
- Early bug detection.
- Controlled code integration.
- Documented development history.

### DevOps Best Practices

1. Protect the main branch.
2. Require code reviews for important changes.
3. Use meaningful Pull Request titles.
4. Test changes before merging.
5. Never expose secrets in pull requests.

### Interview Questions

**Q1. What is a Pull Request?**

A Pull Request proposes changes from one branch to another.

**Q2. What is Code Review?**

Code Review is the process of checking code changes for quality, correctness, and maintainability.

**Q3. Why are Pull Requests important?**

They support collaboration, code quality, and controlled merging.
