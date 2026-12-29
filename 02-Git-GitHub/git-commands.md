
# Git Commands – Practical Guide

## 1. Repository Management

| Command | Description |
|---|---|
| `git init` | Initialize a new Git repository |
| `git clone URL` | Clone an existing repository |
| `git status` | Check working tree status |
| `git remote -v` | Display remote repositories |
| `git remote add origin URL` | Add a remote repository |

## 2. Staging and Committing

| Command | Description |
|---|---|
| `git add filename` | Stage a specific file |
| `git add .` | Stage all changes |
| `git commit -m "message"` | Create a commit |
| `git diff` | View unstaged changes |
| `git diff --staged` | View staged changes |

## 3. Push and Pull

| Command | Description |
|---|---|
| `git push` | Upload local commits |
| `git pull` | Fetch and integrate remote changes |
| `git fetch` | Download remote updates |
| `git push -u origin main` | Push and set upstream branch |

## 4. Commit History

```bash
git log
git log --oneline
git show HEAD
```

## 5. Practical Git Workflow

```bash
# Check repository status
git status

# Stage changes
git add .

# Commit changes
git commit -m "Update project documentation"

# Push changes
git push
```

## 6. DevOps Best Practices

1. Write meaningful commit messages.
2. Commit small and logical changes.
3. Review changes before committing.
4. Never commit passwords, API keys or secrets.
5. Pull remote changes before starting collaborative work.

## 7. Interview Questions

**Q1. What is git add?**

It stages changes for the next commit.

**Q2. What is git commit?**

It saves staged changes in local repository history.

**Q3. What is git push?**

It uploads local commits to a remote repository.

**Q4. What is git pull?**

It fetches and integrates changes from a remote repository.

**Q5. What is git remote?**

It manages connections to remote repositories.
