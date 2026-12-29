# Azure Production Deployment Checklist

## 1. Introduction

Production deployment is the process of releasing an application or infrastructure configuration into a live environment used by real users.

A DevOps Engineer must ensure that deployments are:

- Secure
- Reliable
- Scalable
- Monitored
- Recoverable
- Cost-effective

This checklist covers important areas that should be reviewed before deploying workloads to Microsoft Azure.

---

## 2. Infrastructure Readiness

Before deploying an application, verify that the required Azure infrastructure is configured correctly.

| Check | Description |
|---|---|
| Resource Group | Correct resource group exists |
| Region | Appropriate Azure region selected |
| Virtual Network | Network configuration verified |
| Subnets | Subnets and address ranges configured |
| NSG | Required network security rules configured |
| DNS | Name resolution verified |
| Private Endpoint | Private connectivity configured where required |
| Availability | Appropriate availability configuration selected |

### Infrastructure Checklist

- [ ] Resource groups follow naming conventions.
- [ ] Correct Azure region is selected.
- [ ] Network address ranges do not conflict.
- [ ] NSG rules follow least-privilege principles.
- [ ] Private connectivity is configured where required.
- [ ] Resource tags are applied.
- [ ] Infrastructure is managed through Terraform or another IaC tool.

---

## 3. Identity and Access Management

Security is one of the most important parts of production deployment.

Use Microsoft Entra ID and Azure RBAC to manage access.

### Checklist

- [ ] Users have appropriate access.
- [ ] Least-privilege permissions are applied.
- [ ] Managed identities are used where supported.
- [ ] Service connections are secured.
- [ ] Workload Identity Federation is configured where supported.
- [ ] Production access is restricted.
- [ ] Administrative access is reviewed.
- [ ] Secrets are not stored in source code.

### Important Azure Roles

| Role | Purpose |
|---|---|
| Reader | View resources |
| Contributor | Manage resources |
| Owner | Manage resources and access |
| User Access Administrator | Manage access to Azure resources |

Assign roles only at the scope required for the task.

---

## 4. Application Readiness

The application should be tested before production deployment.

### Checklist

- [ ] Application builds successfully.
- [ ] Unit tests pass.
- [ ] Integration tests pass.
- [ ] Application configuration is verified.
- [ ] Database connectivity is tested.
- [ ] Health endpoint is available.
- [ ] Error handling is implemented.
- [ ] Dependencies are reviewed.
- [ ] Application logs are configured.

For .NET applications, verify the target framework and runtime compatibility.

Example:

```bash
dotnet restore
dotnet build -c Release
dotnet test -c Release
dotnet publish -c Release
```

---

## 5. CI/CD Pipeline Readiness

A production pipeline should be predictable and secure.

### Checklist

- [ ] Source code is stored in version control.
- [ ] Build pipeline is configured.
- [ ] Automated tests are included.
- [ ] Deployment stages are configured.
- [ ] Production approval is enabled where required.
- [ ] Service connections are restricted.
- [ ] Secrets are protected.
- [ ] Deployment logs are available.
- [ ] Failed deployments can be investigated.

### Example CI/CD Workflow

```text
Developer Pushes Code
        |
        v
Source Control
        |
        v
Build Application
        |
        v
Run Automated Tests
        |
        v
Security Checks
        |
        v
Deploy to Staging
        |
        v
Smoke Tests
        |
        v
Production Approval
        |
        v
Production Deployment
        |
        v
Post-Deployment Verification
```

---

## 6. Database Readiness

Database problems can cause major production incidents.

### Checklist

- [ ] Database configuration is verified.
- [ ] Database credentials are protected.
- [ ] Firewall rules are restricted.
- [ ] Private connectivity is configured where required.
- [ ] Database migrations are reviewed.
- [ ] Automated backup settings are verified.
- [ ] Restore procedures are tested.
- [ ] Database performance is monitored.
- [ ] Connection pooling is configured appropriately.

Never run an unreviewed destructive database migration directly in production.

---

## 7. Security Readiness

Security checks should be completed before deployment.

### Checklist

- [ ] HTTPS is enabled.
- [ ] TLS configuration is appropriate.
- [ ] Secrets are stored securely.
- [ ] Managed identity is used where appropriate.
- [ ] Network access is restricted.
- [ ] Container images are scanned.
- [ ] Dependencies are checked for vulnerabilities.
- [ ] Security logs are available.
- [ ] Administrative permissions are reviewed.
- [ ] Data encryption requirements are satisfied.

### Common Azure Security Services

| Service | Purpose |
|---|---|
| Microsoft Entra ID | Identity management |
| Azure Key Vault | Secret and key management |
| Microsoft Defender for Cloud | Cloud security posture and workload protection |
| Azure Firewall | Network traffic filtering |
| Azure Policy | Governance and compliance |
| Azure Monitor | Monitoring and diagnostics |

---

## 8. Monitoring and Alerting

Monitoring helps detect production problems quickly.

### Important Metrics

| Metric | What It Helps Identify |
|---|---|
| CPU Usage | High compute utilization |
| Memory Usage | Memory pressure |
| Response Time | Slow application responses |
| HTTP 5xx Errors | Server-side failures |
| Availability | Application uptime |
| Database CPU | Database performance pressure |
| Storage Usage | Storage capacity issues |

### Checklist

- [ ] Azure Monitor is configured.
- [ ] Application Insights is configured where appropriate.
- [ ] Log Analytics is available where required.
- [ ] Critical alerts are configured.
- [ ] Action Groups have valid notification channels.
- [ ] Logs are retained according to requirements.
- [ ] Dashboards are available.
- [ ] Alert notifications are tested.

---

## 9. Backup and Disaster Recovery

Production applications must have a recovery strategy.

### Checklist

- [ ] Backup policy is configured.
- [ ] Backup retention is reviewed.
- [ ] Database restore is tested.
- [ ] Recovery Point Objective (RPO) is defined.
- [ ] Recovery Time Objective (RTO) is defined.
- [ ] Disaster recovery architecture is documented.
- [ ] Regional recovery requirements are reviewed.
- [ ] Recovery procedures are tested.

### RPO vs RTO

| Term | Meaning |
|---|---|
| RPO | Maximum acceptable data loss measured in time |
| RTO | Target time to restore service after disruption |

Example:

- RPO: 15 minutes.
- RTO: 2 hours.

These are example targets, not automatic Azure guarantees.

---

## 10. Performance and Scalability

Production infrastructure should handle expected application traffic.

### Checklist

- [ ] CPU capacity is sufficient.
- [ ] Memory capacity is sufficient.
- [ ] Database performance is reviewed.
- [ ] Autoscaling is configured where appropriate.
- [ ] Load balancing is configured where required.
- [ ] Performance testing is completed.
- [ ] Application bottlenecks are reviewed.
- [ ] Capacity limits are understood.

---

## 11. Cost Management

Cloud cost management is part of production operations.

### Checklist

- [ ] Azure budget is configured.
- [ ] Cost alerts are configured.
- [ ] Resource sizing is reviewed.
- [ ] Unused resources are identified.
- [ ] Storage costs are reviewed.
- [ ] Monitoring costs are considered.
- [ ] Network data transfer costs are reviewed.
- [ ] Reserved capacity or savings options are evaluated where appropriate.

Remember: Azure budgets and alerts help monitor spending but do not automatically stop all charges.

---

## 12. Post-Deployment Verification

After deployment, verify that the application and infrastructure are working correctly.

### Checklist

- [ ] Deployment completed successfully.
- [ ] Application URL is accessible.
- [ ] Health endpoint returns success.
- [ ] Database connectivity works.
- [ ] Authentication works.
- [ ] Important application features work.
- [ ] No unexpected errors appear in logs.
- [ ] Monitoring dashboards show healthy status.
- [ ] Alerts are functioning.
- [ ] Deployment version is recorded.

Example health check:

```bash
curl -i https://YOUR_APPLICATION_URL/health
```

Expected result:

```text
HTTP/1.1 200 OK
```

The exact response depends on the application's health endpoint implementation.

---

## 13. Rollback Strategy

A rollback strategy helps restore a previous working version if a deployment fails.

Possible approaches:

- Redeploy the previous application artifact.
- Use App Service deployment slots where supported.
- Roll back a container image version.
- Use a controlled database migration recovery plan.
- Restore infrastructure configuration through version control.

### Example Container Rollback

```text
Current Version: v2
       |
       v
Deployment Problem
       |
       v
Select Previous Version
       |
       v
Deploy Version: v1
       |
       v
Verify Application
```

Database rollback requires special care because application and schema changes may not be backward compatible.

---

## 14. Production Deployment Sign-Off

Before releasing a major production change, record the following information:

| Item | Example |
|---|---|
| Application | WebBizManager |
| Environment | Production |
| Version | v1.0.0 |
| Deployment Method | Azure DevOps Pipeline |
| Infrastructure | Terraform |
| Database | Azure SQL Database |
| Monitoring | Azure Monitor |
| Rollback Plan | Previous application version |
| Approval | Authorized reviewer |

Never invent approval or verification records. Record the actual deployment status.

---

## 15. DevOps Interview Questions

**Q1. What is production deployment?**

It is the process of releasing an application or infrastructure configuration into a live environment.

**Q2. What is a smoke test?**

A smoke test verifies that the most important application functions work after deployment.

**Q3. What is rollback?**

Rollback means returning to a previous working application or configuration version.

**Q4. What is RPO?**

Recovery Point Objective defines the maximum acceptable data loss measured in time.

**Q5. What is RTO?**

Recovery Time Objective defines the target time for restoring a service after disruption.

**Q6. Why is monitoring important?**

Monitoring helps detect failures, performance problems, and unusual resource usage.

**Q7. Why use managed identity?**

It allows supported Azure services to authenticate without storing credentials in application configuration.

**Q8. What is the purpose of a deployment approval?**

It adds a controlled review step before sensitive deployments, especially production releases.

**Q9. What is the difference between CI and CD?**

Continuous Integration automates integration and validation of code changes. Continuous Delivery or Deployment automates preparing or releasing changes.

**Q10. What should you check after a failed deployment?**

Review pipeline logs, application logs, infrastructure status, configuration, permissions, and health checks.

---

## 16. Summary

A production deployment checklist helps DevOps Engineers release applications safely and consistently.

Important areas include:

- Infrastructure readiness.
- Identity and access management.
- Application testing.
- CI/CD security.
- Database readiness.
- Monitoring and alerting.
- Backup and disaster recovery.
- Performance and scalability.
- Cost management.
- Rollback planning.

A successful production deployment is not just about making an application run. It is about ensuring that the application remains secure, reliable, observable, and recoverable.
