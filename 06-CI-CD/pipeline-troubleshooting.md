# CI/CD Pipeline Troubleshooting

## 1. What Is Pipeline Troubleshooting?

Pipeline troubleshooting is the process of identifying and resolving errors that occur during automated software building, testing, packaging, and deployment.

A DevOps Engineer should understand how to investigate pipeline failures and identify their root causes.

## 2. Common CI/CD Pipeline Stages

A typical CI/CD pipeline contains:

1. Source Code Checkout
2. Dependency Installation
3. Application Build
4. Automated Testing
5. Code Quality Analysis
6. Artifact Publishing
7. Deployment

A failure in any stage can cause the pipeline to fail.

## 3. Common Pipeline Failures

### Problem 1: Source Code Checkout Failure

**Possible reasons:**
- Incorrect repository URL.
- Authentication failure.
- Missing repository permissions.
- Invalid branch name.

**Troubleshooting:**
- Verify repository URL.
- Check branch configuration.
- Review repository permissions.
- Check access tokens or service connections.

### Problem 2: Dependency Restore Failure

**Possible reasons:**
- Internet connectivity problems.
- Incorrect package versions.
- NuGet feed authentication failure.
- Missing package source configuration.

**For .NET applications:**

```bash
dotnet restore
```

Check the NuGet configuration and package sources.

### Problem 3: Application Build Failure

**Possible reasons:**
- Compilation errors.
- Incorrect SDK version.
- Missing dependencies.
- Incorrect project path.
- Configuration errors.

**Troubleshooting:**

```bash
dotnet --info
dotnet restore
dotnet build --configuration Release
```

Verify that the installed SDK meets the project's requirements.

### Problem 4: Automated Test Failure

**Possible reasons:**
- Failed unit tests.
- Incorrect test configuration.
- Missing test dependencies.
- Environment-specific failures.

**Troubleshooting:**

```bash
dotnet test --configuration Release --verbosity normal
```

Review the failed test names and error messages.

### Problem 5: Docker Image Build Failure

**Possible reasons:**
- Incorrect Dockerfile.
- Missing files in build context.
- Invalid Docker commands.
- Dependency installation failure.

**Troubleshooting:**

```bash
docker build --progress=plain -t myapp .
```

Check Dockerfile instructions and `.dockerignore`.

### Problem 6: Docker Registry Push Failure

**Possible reasons:**
- Incorrect registry URL.
- Authentication failure.
- Missing repository permissions.
- Incorrect image tag.

**Troubleshooting:**

```bash
docker images
docker login
docker push <registry>/<image>:<tag>
```

Verify registry authentication and push permissions.

### Problem 7: Deployment Failure

**Possible reasons:**
- Incorrect deployment configuration.
- Missing environment variables.
- Authentication failure.
- Insufficient permissions.
- Application startup failure.
- Network connectivity issues.

**Troubleshooting:**

- Review deployment logs.
- Verify target environment.
- Check service connection permissions.
- Validate application configuration.
- Check application health after deployment.

## 4. How to Read Pipeline Logs

Pipeline logs provide information about each executed step.

A systematic approach:

1. Open the failed pipeline run.
2. Identify the failed stage.
3. Open the failed job.
4. Find the failed task or step.
5. Read the error message.
6. Identify the root cause.
7. Apply the fix.
8. Run the pipeline again.

Do not assume that the last displayed error is always the original cause. Review earlier log entries too.

## 5. GitHub Actions Troubleshooting

Useful commands and checks:

### Check Workflow Configuration

Verify:
- YAML indentation.
- Workflow file location.
- Trigger configuration.
- Job and step names.
- Action versions.

### Enable Debug Logging

GitHub Actions supports debug logging through repository secrets:

- `ACTIONS_STEP_DEBUG`
- `ACTIONS_RUNNER_DEBUG`

Set the required value to `true` when additional diagnostic logs are needed.

Avoid exposing sensitive information in debug logs.

## 6. Azure DevOps Pipeline Troubleshooting

Check the following:

- Pipeline execution history.
- Failed task logs.
- Agent availability.
- Service connection permissions.
- Variable configuration.
- YAML syntax.
- Artifact publishing.
- Deployment environment.

For self-hosted agents, also verify agent connectivity, installed tools, disk space, and permissions.

## 7. Common CI/CD Errors and Solutions

| Error | Possible Solution |
|---|---|
| Authentication failed | Verify credentials and permissions |
| Package restore failed | Check package sources and network |
| Build failed | Review compilation errors and SDK version |
| Tests failed | Investigate failed test cases |
| Docker build failed | Review Dockerfile and build context |
| Registry push denied | Check registry permissions |
| Deployment failed | Review deployment logs and configuration |
| Agent unavailable | Check agent status and connectivity |

## 8. Pipeline Troubleshooting Best Practices

- Read complete error messages.
- Investigate the first meaningful failure.
- Check YAML syntax and indentation.
- Verify SDK and tool versions.
- Review pipeline permissions.
- Never expose secrets in logs.
- Keep build agents updated.
- Use reproducible build environments.
- Test fixes before deploying to production.
- Document recurring issues and their solutions.

## 9. Interview Questions

**Q1. What is pipeline troubleshooting?**

It is the process of identifying and resolving failures in CI/CD pipelines.

**Q2. How do you troubleshoot a failed pipeline?**

Review pipeline logs, identify the failed stage, investigate the root cause, fix the issue, and rerun the pipeline.

**Q3. What causes a .NET build failure in CI/CD?**

Common causes include SDK mismatch, compilation errors, missing dependencies, and incorrect project paths.

**Q4. How do you troubleshoot a Docker build failure?**

Review Docker build output, Dockerfile instructions, build context, and dependency installation.

**Q5. What is the purpose of pipeline logs?**

They provide execution details and error messages that help diagnose failures.

**Q6. What is a self-hosted agent issue?**

It can involve agent connectivity, missing software, resource limitations, or incorrect permissions.

**Q7. Why is root cause analysis important?**

It helps resolve the actual problem and prevents the same failure from recurring.

## 10. Practical Lab Roadmap

Later, practice these tasks:

1. Create a GitHub Actions CI pipeline.
2. Introduce an incorrect .NET SDK version.
3. Identify the build failure from logs.
4. Fix the SDK configuration.
5. Introduce a failing automated test.
6. Investigate the test failure.
7. Create a Docker image build pipeline.
8. Investigate a Docker build failure.
9. Configure an Azure DevOps pipeline.
10. Troubleshoot a deployment failure.

---

## Summary

Pipeline troubleshooting is an essential DevOps skill.

You should be able to read logs, investigate failed stages, identify root causes, fix configuration problems, and verify successful pipeline execution.
