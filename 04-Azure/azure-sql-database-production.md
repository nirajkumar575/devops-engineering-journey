# Azure SQL Database Production Operations

## 1. Introduction

Azure SQL Database is a fully managed relational database service provided by Microsoft Azure.

It is based on Microsoft SQL Server and is commonly used by enterprise applications.

A DevOps Engineer should understand how to deploy, secure, monitor, back up, and troubleshoot Azure SQL Database.

## 2. Azure SQL Database Architecture

```text
Developer / Application
          |
          v
     Azure App Service
          |
          v
    Azure SQL Database
          |
          v
      Database Storage
          |
          v
   Backup and Recovery
```

The application connects to Azure SQL Database using a connection string and an appropriate authentication method.

## 3. Important Azure SQL Components

| Component | Purpose |
|---|---|
| SQL Server logical server | Provides a logical management and connection endpoint |
| SQL Database | Stores application data |
| Firewall Rules | Controls allowed network connections |
| Private Endpoint | Provides private connectivity |
| Microsoft Entra ID | Supports identity-based authentication |
| Azure Monitor | Provides monitoring and diagnostics |
| Automated Backups | Supports database recovery |

## 4. SQL Server vs Azure SQL Database

| SQL Server | Azure SQL Database |
|---|---|
| Can run on physical or virtual machines | Managed Azure database service |
| Administrator manages infrastructure | Microsoft manages much of the infrastructure |
| Backup configuration is managed by the operator | Automated backups are included |
| Patching is operator-managed | Platform-managed maintenance |
| Scaling requires infrastructure planning | Offers configurable service tiers |

Azure SQL Database is a Platform as a Service (PaaS) offering.

## 5. Azure SQL Database Service Tiers

Azure SQL Database provides different purchasing and compute options.

Common options include:

- General Purpose
- Business Critical
- Hyperscale
- Serverless compute (available with supported configurations)

| Option | Typical Use |
|---|---|
| General Purpose | General application workloads |
| Business Critical | Workloads requiring high performance and availability |
| Hyperscale | Large databases and workloads requiring flexible storage scaling |
| Serverless | Intermittent workloads with supported auto-scaling behavior |

Always check regional availability and current pricing before selecting a service tier.

## 6. Azure SQL Connection String

Applications use connection strings to connect to Azure SQL Database.

Example:

```text
Server=tcp:YOUR_SERVER.database.windows.net,1433;
Initial Catalog=YOUR_DATABASE;
Encrypt=True;
TrustServerCertificate=False;
Connection Timeout=30;
```

Authentication must also be configured appropriately.

For production applications, prefer Microsoft Entra authentication or managed identity where supported.

Never commit passwords, access tokens, or complete production connection strings to GitHub.

## 7. Azure CLI: SQL Database Management

Azure CLI provides commands to manage Azure SQL resources.

### List SQL Servers

```bash
az sql server list \
  --resource-group DevOps-Practice-RG \
  --output table
```

### List Databases

```bash
az sql db list \
  --resource-group DevOps-Practice-RG \
  --server YOUR_SQL_SERVER \
  --output table
```

### Show Database Details

```bash
az sql db show \
  --resource-group DevOps-Practice-RG \
  --server YOUR_SQL_SERVER \
  --name YOUR_DATABASE
```

### Check Available Database SKUs

```bash
az sql db list-editions \
  --location centralindia \
  --output table
```

### Important

Replace placeholder values with your actual Azure resource names.

Do not change an existing production database SKU without checking its performance, availability, and estimated cost impact.

## 8. Azure SQL Firewall Rules

Azure SQL Server firewall rules control which public IP addresses can connect through the public endpoint.

Example:

```bash
az sql server firewall-rule create \
  --resource-group DevOps-Practice-RG \
  --server YOUR_SQL_SERVER \
  --name AllowOfficeIP \
  --start-ip-address YOUR_START_IP \
  --end-ip-address YOUR_END_IP
```

List firewall rules:

```bash
az sql server firewall-rule list \
  --resource-group DevOps-Practice-RG \
  --server YOUR_SQL_SERVER \
  --output table
```

Delete a firewall rule:

```bash
az sql server firewall-rule delete \
  --resource-group DevOps-Practice-RG \
  --server YOUR_SQL_SERVER \
  --name AllowOfficeIP
```

### Security Best Practices

- Allow only required IP addresses.
- Avoid broad public access.
- Do not use `0.0.0.0` to `255.255.255.255` as a general security solution.
- Prefer private endpoints for private network connectivity.
- Review firewall rules regularly.

## 9. Azure SQL Private Endpoint

A private endpoint connects Azure SQL Database to a virtual network using a private IP address.

Benefits:

- Reduces exposure to public network access.
- Supports private network architecture.
- Helps secure application-to-database communication.
- Can be integrated with private DNS.

Example architecture:

```text
Azure Virtual Network
         |
         +------------------+
         |                  |
         v                  v
   App Service         Private Endpoint
                            |
                            v
                     Azure SQL Database
```

Private Endpoint requires correct network configuration and DNS resolution.

## 10. Azure SQL Backup and Recovery

Azure SQL Database provides automated backups.

Important backup types include:

| Backup Type | Purpose |
|---|---|
| Full Backup | Captures the complete database |
| Differential Backup | Captures changes since the last full backup |
| Transaction Log Backup | Supports point-in-time recovery |

The platform manages the automated backup schedule.

### Point-in-Time Restore

Point-in-time restore allows recovery of a database to an earlier supported time.

Example CLI command:

```bash
az sql db restore \
  --resource-group DevOps-Practice-RG \
  --server YOUR_SQL_SERVER \
  --name RESTORED_DATABASE \
  --source-database YOUR_DATABASE \
  --time "2026-12-29T10:00:00Z"
```

The restore operation creates a new database rather than overwriting the original database.

The requested restore time must be within the available backup retention period.

### Important

Backup retention and long-term retention options depend on configuration and service capabilities.

Always test database restoration as part of disaster recovery planning.

## 11. Azure SQL High Availability

Azure SQL Database provides platform-managed high availability.

Important concepts:

- Availability zones where supported.
- Replication.
- Automatic failover.
- Service-level agreements.
- Disaster recovery options.

For cross-region disaster recovery, consider active geo-replication or failover groups where appropriate.

High availability and disaster recovery are different:

- High availability reduces downtime from local failures.
- Disaster recovery helps recover from larger regional or service disruptions.

## 12. Azure SQL Monitoring

Azure Monitor helps monitor database health and performance.

Important metrics include:

| Metric | Purpose |
|---|---|
| CPU Percentage | Measures compute utilization |
| Data IO Percentage | Measures data read/write utilization |
| Log IO Percentage | Measures transaction log utilization |
| Storage Used | Shows database storage consumption |
| Sessions Count | Tracks active sessions |
| Deadlocks | Helps identify concurrency problems |

### Monitoring CLI

```bash
az monitor metrics list-definitions \
  --resource YOUR_DATABASE_RESOURCE_ID \
  --output table
```

Query a metric:

```bash
az monitor metrics list \
  --resource YOUR_DATABASE_RESOURCE_ID \
  --metric cpu_percent \
  --output table
```

Metric availability and names can vary by resource type and region. Check the metric definitions before querying.

## 13. Query Performance and Troubleshooting

Common SQL performance problems include:

- Slow queries.
- Missing indexes.
- Blocking.
- Deadlocks.
- Excessive CPU usage.
- High data IO.
- Connection pool exhaustion.

Useful troubleshooting steps:

1. Check Azure SQL metrics.
2. Review Query Store information.
3. Identify expensive queries.
4. Review execution plans.
5. Check indexes.
6. Investigate blocking and deadlocks.
7. Review application connection management.

Azure SQL Query Store helps track query performance over time.

## 14. Azure SQL Security Best Practices

1. Prefer Microsoft Entra authentication.
2. Use managed identity when supported by the application.
3. Avoid storing database passwords in source code.
4. Restrict firewall access.
5. Use Private Endpoints where appropriate.
6. Apply least-privilege database permissions.
7. Enable auditing where required.
8. Review security alerts.
9. Use encryption in transit and at rest.
10. Regularly test backup restoration.

## 15. Azure SQL in CI/CD

Database changes can be integrated into CI/CD pipelines.

Typical workflow:

```text
Developer Changes Database Schema
             |
             v
       GitHub Repository
             |
             v
        CI/CD Pipeline
             |
             v
     Build Database Package
             |
             v
       Validate Changes
             |
             v
      Approval (Production)
             |
             v
     Deploy Database Changes
             |
             v
       Azure SQL Database
             |
             v
       Verify Deployment
```

Common tools include:

- SQL Server Data Tools (SSDT)
- SqlPackage
- Entity Framework Core migrations
- Azure DevOps Pipelines
- GitHub Actions

Database deployments should include backup and rollback planning where applicable.

## 16. Common Problems and Solutions

| Problem | Possible Cause | Solution |
|---|---|---|
| Cannot connect | Firewall restriction | Review firewall rules |
| Login failed | Authentication issue | Verify identity and permissions |
| Database unavailable | Service or connectivity issue | Check Azure service health |
| Slow queries | Poor query performance | Review Query Store and execution plans |
| High CPU | Heavy workload | Identify expensive queries |
| Storage full | Storage capacity reached | Review usage and capacity |
| Connection timeout | Network or connection pool issue | Investigate connectivity and application settings |

## 17. DevOps Interview Questions

**Q1. What is Azure SQL Database?**

Azure SQL Database is a fully managed relational database service based on Microsoft SQL Server.

**Q2. What is PaaS?**

Platform as a Service provides a managed platform where customers focus on applications and data rather than managing the underlying infrastructure.

**Q3. What is an Azure SQL firewall rule?**

It controls which public IP addresses can connect to the SQL logical server through its public endpoint.

**Q4. What is a Private Endpoint?**

It provides private connectivity to an Azure service through a private IP address in a virtual network.

**Q5. What is Point-in-Time Restore?**

It restores a database to an earlier supported time using available backups.

**Q6. What is Query Store?**

Query Store tracks query execution and performance information over time.

**Q7. What is the difference between high availability and disaster recovery?**

High availability minimizes downtime from failures, while disaster recovery focuses on recovery from major disruptions.

**Q8. Why use managed identity?**

Managed identity allows supported Azure services to authenticate to other services without storing credentials in application code.

**Q9. What is Azure SQL auditing?**

Auditing records database events to help monitor activity and support security and compliance requirements.

**Q10. How can Azure SQL be integrated with CI/CD?**

Database schema changes can be packaged, validated, approved, and deployed through automated pipelines.

## 18. Future Practical Lab

In a future practical lab, we will:

1. Inspect an Azure SQL logical server.
2. List existing databases using Azure CLI.
3. Review firewall rules.
4. Check database metrics.
5. Understand automated backup configuration.
6. Explore Point-in-Time Restore.
7. Connect an ASP.NET Core application to Azure SQL.
8. Store application secrets securely.
9. Plan database deployment through CI/CD.

**Cost Warning:** Azure SQL Database can incur charges based on its compute, storage, and purchasing model. Check the current pricing and your subscription limits before changing database configurations or creating additional databases.

## 19. Summary

Azure SQL Database is an important service for cloud-based .NET applications.

A DevOps Engineer should understand:

- SQL Database architecture.
- Firewall and Private Endpoint.
- Authentication and security.
- Backup and restore.
- High availability.
- Performance monitoring.
- Query troubleshooting.
- CI/CD database deployment.

These skills are useful for Azure DevOps Engineer, Cloud Engineer, and DevOps Engineer roles.
