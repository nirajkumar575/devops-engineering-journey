# .NET Automated Testing with GitHub Actions

## 1. Introduction

Automated testing is an important part of the CI/CD pipeline. It helps developers verify that application code works as expected.

In DevOps, automated tests can run automatically whenever code is pushed to GitHub or a Pull Request is created.

## 2. What is xUnit?

xUnit is a popular testing framework for .NET applications.

It helps developers write and execute unit tests.

Other .NET testing frameworks include:

- xUnit
- NUnit
- MSTest

## 3. Types of Software Testing

| Testing Type | Purpose |
|---|---|
| Unit Testing | Tests individual methods or components |
| Integration Testing | Tests interaction between components |
| Functional Testing | Verifies application functionality |
| Regression Testing | Checks that existing features still work |

## 4. Important .NET Testing Commands

```bash
# Create an xUnit test project
dotnet new xunit -n MyApp.Tests

# Add a reference to the application project
dotnet add MyApp.Tests reference MyApp/MyApp.csproj

# Restore project dependencies
dotnet restore

# Build the application
dotnet build

# Run automated tests
dotnet test

# Run tests with detailed output
dotnet test --verbosity normal
```

## 5. GitHub Actions Workflow

GitHub Actions can automatically build and test a .NET application.

Create this workflow file:

`.github/workflows/dotnet-test.yml`

```yaml
name: .NET Automated Testing

on:
  push:
    branches:
      - main
  pull_request:
    branches:
      - main

jobs:
  test:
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

      - name: Run Automated Tests
        run: dotnet test --configuration Release --no-build
```

**Important:** Update the workflow commands with the correct solution or project paths for your repository. The workflow assumes that the test project is included in the solution or discovered from the repository root.

## 6. Benefits of Automated Testing

- Detects bugs early.
- Improves software quality.
- Reduces manual testing.
- Helps prevent regressions.
- Makes CI/CD pipelines more reliable.
- Provides faster feedback to developers.

## 7. DevOps Interview Questions

**Q1. What is automated testing?**

Automated testing is the process of executing software tests automatically using testing tools and scripts.

**Q2. What is xUnit?**

xUnit is a testing framework used to write and execute tests for .NET applications.

**Q3. What is the difference between build and test?**

Build compiles the application code, while tests verify whether the application behaves as expected.

**Q4. Why do we use automated testing in CI/CD?**

To detect bugs early and verify code changes automatically before deployment.

**Q5. What is a unit test?**

A unit test verifies a small individual part of an application, such as a method or function.

## 8. Practical Lab

Practical implementation will be covered later:

- Create an xUnit test project.
- Write unit tests.
- Execute tests using `dotnet test`.
- Integrate automated tests with GitHub Actions.
- Review test results in GitHub Actions.
