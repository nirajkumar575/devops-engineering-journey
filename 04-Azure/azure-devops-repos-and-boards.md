# Azure DevOps Repos and Boards

## 1. What Is Azure DevOps?

Azure DevOps is a Microsoft platform that provides tools for software development, project management, collaboration, and CI/CD automation.

It helps development and operations teams manage the complete software delivery lifecycle.

Main Azure DevOps services:

| Service | Purpose |
|---|---|
| Azure Boards | Work tracking and project management |
| Azure Repos | Git repositories and source control |
| Azure Pipelines | CI/CD automation |
| Azure Test Plans | Software testing management |
| Azure Artifacts | Package management |

## 2. What Is Azure Repos?

Azure Repos is a source control service that hosts Git repositories and Team Foundation Version Control (TFVC).

It helps teams:
- Store source code.
- Track code changes.
- Create branches.
- Review code.
- Manage pull requests.
- Collaborate with developers.

### Important Git Concepts

| Concept | Description |
|---|---|
| Repository | Stores project source code and history |
| Commit | Records a change |
| Branch | Separate line of development |
| Merge | Combines changes from branches |
| Pull Request | Requests review and merging of changes |
| Clone | Copies a repository locally |

## 3. Azure Repos Workflow

```text
Developer
    |
    v
Clone Repository
    |
    v
Create Feature Branch
    |
    v
Write Code
    |
    v
Commit Changes
    |
    v
Push Branch
    |
    v
Create Pull Request
    |
    v
Code Review
    |
    v
Merge into Main
```

## 4. Important Git Commands

Clone a repository:

```bash
git clone <repository-url>
```

Check repository status:

```bash
git status
```

Create a branch:

```bash
git checkout -b feature/login
```

Stage changes:

```bash
git add .
```

Commit changes:

```bash
git commit -m "Add login feature"
```

Push a branch:

```bash
git push -u origin feature/login
```

View branches:

```bash
git branch
```

Switch branches:

```bash
git switch main
```

## 5. What Is Azure Boards?

Azure Boards is a work tracking and project management service.

It helps teams organize development tasks and monitor project progress.

It supports:
- Agile planning
- Scrum workflows
- Kanban boards
- Sprint management
- Backlogs
- Work item tracking
- Dashboards and reports

## 6. Types of Work Items

Azure Boards provides different work item types depending on the selected process.

| Work Item | Purpose |
|---|---|
| Epic | Large business objective |
| Feature | Major functionality |
| User Story | User-focused requirement |
| Product Backlog Item | Requirement in Scrum projects |
| Task | Individual work activity |
| Bug | Defect or issue |
| Issue | General issue tracking |

The exact work item types depend on the project's process template.

## 7. Azure Boards Hierarchy

Example:

```text
Epic: Online Shopping Platform
        |
        v
Feature: User Authentication
        |
        v
User Story: User Login
        |
        +------------------+
        |                  |
        v                  v
Task: Create API     Task: Create UI
        |
        v
Bug: Login Validation Error
```

A bug may also be tracked independently or linked to another work item.

## 8. What Is a Sprint?

A sprint is a fixed period during which a team works on selected tasks or backlog items.

Example:

| Sprint | Duration | Goal |
|---|---|---|
| Sprint 1 | 2 Weeks | Login functionality |
| Sprint 2 | 2 Weeks | Product management |
| Sprint 3 | 2 Weeks | Payment integration |

Teams use sprint planning to decide which work items they can complete.

## 9. What Is a Kanban Board?

A Kanban board visually displays work progress.

Example:

```text
+-------------+-------------+-------------+
| To Do       | In Progress | Done        |
+-------------+-------------+-------------+
| Create API  | Login UI    | Setup Repo  |
| Write Tests | Fix Bug     | DB Setup    |
+-------------+-------------+-------------+
```

It helps teams understand:
- Pending work
- Active work
- Completed work
- Bottlenecks

## 10. Azure Repos and Boards Together

Azure Repos and Azure Boards can be integrated.

Example:

1. Create a task in Azure Boards.
2. Create a Git branch for the task.
3. Make code changes.
4. Commit changes.
5. Link the commit or pull request to the work item.
6. Review the pull request.
7. Complete the work item after successful delivery.

This improves traceability between requirements and code changes.

## 11. Azure DevOps in a CI/CD Workflow

Azure Repos can be used with Azure Pipelines.

```text
Developer
    |
    v
Azure Repos
    |
    v
Pull Request
    |
    v
Build Pipeline
    |
    v
Automated Tests
    |
    v
Approval
    |
    v
Release Pipeline
    |
    v
Azure App Service
```

A DevOps Engineer may:
- Configure repository permissions.
- Maintain branch policies.
- Create pipeline YAML files.
- Configure build and release workflows.
- Manage service connections.
- Support deployments.
- Troubleshoot pipeline failures.

## 12. Branch Policies and Pull Request Best Practices

Use branch policies to protect important branches such as `main`.

Common policies include:
- Require pull requests.
- Require reviewers.
- Require successful builds.
- Require linked work items.
- Prevent direct changes to protected branches.

Good practices:
- Use meaningful branch names.
- Write clear commit messages.
- Keep pull requests focused.
- Review code before merging.
- Delete completed feature branches when appropriate.

## 13. Security Best Practices

- Apply least-privilege permissions.
- Protect main branches.
- Use pull request reviews.
- Avoid storing credentials in repositories.
- Use secure service connections.
- Enable appropriate authentication controls.
- Review repository access regularly.

## 14. Common Problems and Troubleshooting

| Problem | Possible Cause |
|---|---|
| Git authentication failure | Invalid or expired credentials |
| Push rejected | Branch policy or permission issue |
| Merge conflict | Conflicting changes |
| Pipeline not triggered | Incorrect trigger configuration |
| Cannot access repository | Missing permissions |
| Work item not linked | Incorrect commit or PR reference |

## 15. Interview Questions

**Q1. What is Azure DevOps?**

Azure DevOps is a Microsoft platform for source control, project management, testing, and CI/CD automation.

**Q2. What is Azure Repos?**

Azure Repos is a source control service that provides Git repositories and TFVC.

**Q3. What is Azure Boards?**

Azure Boards is a work tracking service used to manage tasks, bugs, backlogs, and sprints.

**Q4. What is a Pull Request?**

A pull request is a request to review and merge changes from one branch into another.

**Q5. What is a Sprint?**

A sprint is a fixed development period during which a team works on selected backlog items.

**Q6. What is a Kanban board?**

A Kanban board visually tracks work through stages such as To Do, In Progress, and Done.

**Q7. What is a Branch Policy?**

A branch policy enforces rules before changes can be merged into a protected branch.

**Q8. What is the difference between Azure Repos and GitHub?**

Both support Git-based source control. Azure Repos is part of Azure DevOps, while GitHub is a separate platform with its own collaboration and automation ecosystem.

## 16. Future Practical Lab

In a future lab, we will:

1. Create an Azure DevOps organization.
2. Create a project.
3. Create a Git repository.
4. Push a sample .NET application.
5. Create work items in Azure Boards.
6. Create feature branches.
7. Open and review pull requests.
8. Configure branch policies.
9. Connect the repository to a CI/CD pipeline.

## Conclusion

Azure DevOps Repos and Boards are important tools for team collaboration and software delivery.

A DevOps Engineer should understand Git workflows, repository permissions, pull requests, work tracking, sprint planning, and CI/CD integration.
