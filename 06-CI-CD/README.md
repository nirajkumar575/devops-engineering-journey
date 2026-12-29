
# CI/CD with GitHub Actions

## 1. What is CI/CD?

CI/CD stands for Continuous Integration and Continuous Delivery or Continuous Deployment.

It automates software building, testing, and deployment.

## 2. Continuous Integration (CI)

CI is the practice of frequently integrating code changes into a shared repository.

Typical CI activities:
- Code checkout
- Dependency installation
- Application build
- Automated testing
- Code quality checks

## 3. Continuous Delivery (CD)

Continuous Delivery automates the process of preparing an application for release.

Continuous Deployment goes further by automatically deploying successful changes to production.

## 4. What is GitHub Actions?

GitHub Actions is a CI/CD automation platform integrated with GitHub.

It uses workflow files written in YAML.

## 5. CI/CD Pipeline Workflow

1. Developer pushes code to GitHub.
2. GitHub Actions detects the event.
3. A workflow starts.
4. Code is checked out.
5. Application is built.
6. Automated tests are executed.
7. Successful changes can be deployed.

## 6. Benefits of CI/CD

- Faster software delivery.
- Automated testing.
- Fewer manual errors.
- Consistent deployments.
- Improved collaboration.

## 7. DevOps Interview Questions

**Q1. What is CI?**

Continuous Integration is the practice of frequently integrating code changes and validating them automatically.

**Q2. What is CD?**

Continuous Delivery or Continuous Deployment automates the software release and deployment process.

**Q3. What is GitHub Actions?**

GitHub Actions is a platform for automating development workflows.

**Q4. What is a CI/CD pipeline?**

It is an automated sequence of steps used to build, test, and deliver software.



## 8. .NET CI Pipeline with GitHub Actions

### Objective

Automate the restore, build, and test processes of a .NET application using GitHub Actions.

### CI Pipeline Stages

1. Checkout source code.
2. Install the .NET SDK.
3. Restore NuGet dependencies.
4. Build the application.
5. Run automated tests.

### GitHub Actions Workflow

Create the workflow file:

`.github/workflows/dotnet-ci.yml`

```yaml
name: .NET CI Pipeline

on:
  push:
    branches: [main]
  pull_request:
    branches: [main]
  workflow_dispatch:

jobs:
  build:
    runs-on: ubuntu-latest

    steps:
      - name: Checkout Repository
        uses: actions/checkout@v4

      - name: Setup .NET
        uses: actions/setup-dotnet@v4
        with:
          dotnet-version: '8.0.x'

      - name: Restore Dependencies
        run: dotnet restore

      - name: Build Application
        run: dotnet build --configuration Release --no-restore

      - name: Run Tests
        run: dotnet test --configuration Release --no-build
```

### Important Commands

| Command | Purpose |
|---|---|
| `dotnet restore` | Restore NuGet packages |
| `dotnet build` | Compile the application |
| `dotnet test` | Execute automated tests |

### Benefits

- Automated .NET builds.
- Early detection of compilation errors.
- Automated test execution.
- Consistent CI workflow.
- Better code quality.

### Interview Questions

**Q1. What is dotnet restore?**

It downloads and restores project dependencies.

**Q2. What is dotnet build?**

It compiles a .NET application.

**Q3. What is dotnet test?**

It runs automated tests in a .NET solution.

**Q4. What is a GitHub Actions runner?**

A machine that executes workflow jobs and steps.



## 9. ASP.NET Core .NET 8 CI Pipeline

### Objective

Automate the build process of an ASP.NET Core application using GitHub Actions.

### Pipeline Stages

1. Checkout source code.
2. Install .NET 8 SDK.
3. Restore NuGet dependencies.
4. Build the application in Release configuration.

### Trigger Events

- Push to main branch.
- Pull request targeting main.
- Manual workflow execution.

### Benefits

- Automatic application builds.
- Early detection of compilation errors.
- Consistent build environment.
- Reduced manual effort.


## 10. Automated Testing with .NET and GitHub Actions

### What is Automated Testing?

Automated testing is the process of executing software tests automatically to verify that an application works as expected.

### Types of .NET Testing

| Testing Type | Purpose |
|---|---|
| Unit Testing | Tests individual methods or components |
| Integration Testing | Tests interactions between components |
| Functional Testing | Tests application functionality |
| Regression Testing | Checks whether existing features still work |

### Popular .NET Testing Frameworks

- xUnit
- NUnit
- MSTest

### Important .NET Testing Commands

```bash
# Create an xUnit test project
dotnet new xunit -n AspNetCoreEmpty.Tests

# Restore dependencies
dotnet restore

# Build solution
dotnet build --configuration Release

# Run automated tests
dotnet test --configuration Release

# Run tests with detailed output
dotnet test --verbosity normal
```

### GitHub Actions Testing Workflow

A typical .NET CI pipeline performs these steps:

1. Checkout source code.
2. Setup .NET SDK.
3. Restore dependencies.
4. Build the application.
5. Execute automated tests.
6. Report success or failure.

### Benefits

- Detects bugs early.
- Improves application quality.
- Reduces manual testing.
- Prevents regressions.
- Supports reliable software delivery.

### Interview Questions

**Q1. What is Unit Testing?**

Unit testing verifies individual units of code independently.

**Q2. What is xUnit?**

xUnit is a popular open-source testing framework for .NET applications.

**Q3. Which command runs .NET tests?**

`dotnet test`

**Q4. Why do we use automated testing in CI/CD?**

To detect defects automatically before application deployment.
