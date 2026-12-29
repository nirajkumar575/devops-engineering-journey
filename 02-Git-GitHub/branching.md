
# Git Branching and Merging

## 1. What is Git Branching?

Git branching allows developers to work on different features, bug fixes, and improvements independently without directly changing the main branch.

## 2. Common Branch Commands

```bash
# List branches
git branch

# Create a branch
git branch feature-login

# Switch to a branch
git switch feature-login

# Create and switch to a new branch
git switch -c feature-login

# Merge a branch into the current branch
git merge feature-login

# Delete a merged branch
git branch -d feature-login
```

## 3. Practical Branch Workflow

```bash
# Create a feature branch
git switch -c feature-login

# Make code changes
# Stage changes
git add .

# Commit changes
git commit -m "Add login feature"

# Switch to main
git switch main

# Merge feature branch
git merge feature-login

# Push changes
git push
```

## 4. Branching Best Practices

1. Keep the main branch stable.
2. Use separate branches for new features.
3. Write meaningful branch names.
4. Commit small and logical changes.
5. Review changes before merging.

## 5. Interview Questions

**Q1. What is a Git branch?**

A branch is an independent line of development.

**Q2. Which command creates a branch?**

`git branch branch-name`

**Q3. What is merging?**

Merging combines changes from one branch into another.

**Q4. What is the main branch?**

The primary branch of a repository, commonly named `main`.

**Q5. What is a merge conflict?**

A merge conflict occurs when Git cannot automatically combine changes from different branches.



## 6. Git Merge and Merge Conflicts

### What is Git Merge?

Git merge combines changes from one branch into another branch.

### Basic Merge Commands

```bash
# Check current branch
git branch

# Switch to main
git switch main

# Merge feature branch
git merge feature-login

# Delete merged branch
git branch -d feature-login
```

### What is a Merge Conflict?

A merge conflict occurs when Git cannot automatically combine changes from different branches, usually because the same part of a file has been modified differently.

### How to Resolve a Merge Conflict

1. Run `git status` to identify conflicted files.
2. Open the conflicted file.
3. Review both versions of the changes.
4. Edit the file and keep the correct content.
5. Remove conflict markers.
6. Stage the resolved file.
7. Commit the merge resolution if required.

### Useful Commands

```bash
git status
git diff
git add filename
git commit -m "Resolve merge conflict"
```

### Best Practices

- Pull the latest changes before merging.
- Review code before merging.
- Resolve conflicts carefully.
- Test the application after merging.
- Use pull requests for team collaboration.

### Interview Questions

**Q1. What is Git Merge?**

It combines changes from one branch into another.

**Q2. What is a merge conflict?**

It occurs when Git cannot automatically combine conflicting changes.

**Q3. How do you check merge conflicts?**

Use `git status`.

**Q4. How do you complete a merge after resolving conflicts?**

Stage the resolved files and complete the merge as indicated by Git.
