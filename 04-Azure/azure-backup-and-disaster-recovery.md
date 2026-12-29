# Azure Backup and Disaster Recovery

## 1. Introduction

Backup and Disaster Recovery are important practices for protecting business data and maintaining application availability.

In cloud environments, hardware failures, accidental deletion, cyberattacks, and regional outages can affect applications and infrastructure.

Azure provides services to protect data and recover workloads.

## 2. What is Backup?

Backup is the process of creating copies of data so that it can be restored when the original data is lost, corrupted, or accidentally deleted.

Examples:
- Virtual Machine backup
- Database backup
- File backup
- Storage backup
- Application data backup

### Example

```text
Production Database
        |
        |
    Backup Process
        |
        |
   Backup Storage
        |
        |
   Recovery When Needed
```

## 3. What is Disaster Recovery?

Disaster Recovery (DR) is the process of restoring applications, infrastructure, and services after a major failure or disaster.

Examples:
- Azure region outage
- Data center failure
- Major application failure
- Ransomware incident
- Network infrastructure failure

Backup protects data. Disaster Recovery focuses on restoring services and business operations.

## 4. Azure Backup

Azure Backup is a managed backup service used to protect supported workloads.

It can protect:
- Azure Virtual Machines
- Azure Files
- Supported on-premises workloads
- Selected database workloads through supported backup solutions

### Key Benefits

1. Centralized backup management.
2. Scheduled backups.
3. Retention policies.
4. Recovery points.
5. Monitoring and reporting.
6. Secure backup storage options.

## 5. Recovery Services Vault

A Recovery Services Vault is an Azure resource used to manage backup and recovery data for supported workloads.

It provides:
- Backup configuration
- Backup policies
- Recovery points
- Restore operations
- Monitoring

A Backup vault is a separate Azure resource used by supported newer backup solutions. The appropriate vault depends on the workload.

## 6. Azure Site Recovery

Azure Site Recovery is a disaster recovery service that helps replicate supported workloads and coordinate recovery during outages.

It supports disaster recovery scenarios such as:
- Azure VM replication between supported regions
- Replication of supported on-premises workloads to Azure
- Recovery plans
- Test failovers

### Example Architecture

```text
      Primary Azure Region
               |
               |
       Production VM
               |
               |
      Azure Site Recovery
               |
               |
       Replication Data
               |
               |
      Secondary Azure Region
               |
               |
       Recovery VM
```

The architecture depends on the source workload, target region, and supported replication configuration.

## 7. Backup vs Disaster Recovery

| Feature | Backup | Disaster Recovery |
|---|---|---|
| Purpose | Protects data | Restores services |
| Focus | Data recovery | Business continuity |
| Recovery | Restore selected data or workloads | Recover workloads and operations |
| Example | Restore deleted files | Recover application in another region |
| Technology | Azure Backup | Azure Site Recovery and other DR solutions |

Both are necessary for a complete protection strategy.

## 8. Important DR Concepts

### RPO – Recovery Point Objective

RPO defines the maximum acceptable amount of data loss measured in time.

Example:

If RPO is 1 hour, the recovery strategy aims to limit data loss to approximately one hour of changes.

### RTO – Recovery Time Objective

RTO defines the target maximum time required to restore a service after a disruption.

Example:

If RTO is 4 hours, the recovery strategy aims to restore the service within four hours.

### Example

```text
RPO = 1 Hour
RTO = 4 Hours
```

| Concept | Meaning |
|---|---|
| RPO | How much data loss is acceptable |
| RTO | How long service recovery can take |

## 9. Backup Retention Policy

A retention policy defines how long backup recovery points are kept.

Example:

| Backup Type | Example Retention |
|---|---|
| Daily | 7 days |
| Weekly | 4 weeks |
| Monthly | 12 months |
| Yearly | 5 years |

These are example policy values, not universal Azure defaults.

Retention should be based on business requirements, compliance, recovery needs, and cost.

## 10. Azure Backup Best Practices

1. Configure regular backups.
2. Define retention policies.
3. Enable appropriate security protections.
4. Restrict access to backup resources.
5. Monitor backup job failures.
6. Test restore operations regularly.
7. Keep backup policies documented.
8. Review backup costs.
9. Protect backup administration credentials.
10. Keep copies isolated where required by the security strategy.

## 11. Azure Site Recovery Best Practices

1. Define RPO and RTO requirements.
2. Select an appropriate recovery region.
3. Configure replication for supported workloads.
4. Create recovery plans where appropriate.
5. Perform test failovers.
6. Monitor replication health.
7. Document recovery procedures.
8. Validate application dependencies.
9. Review network and DNS changes required during failover.
10. Test failback procedures where supported.

## 12. Common Troubleshooting

| Problem | Possible Cause |
|---|---|
| Backup failed | Configuration or permissions issue |
| Recovery point unavailable | Backup job failure or retention expiry |
| Replication unhealthy | Network or replication issue |
| Restore failed | Missing permissions or incorrect recovery configuration |
| Failover failed | Target infrastructure or dependency issue |
| Recovery taking too long | Insufficient capacity or incomplete DR planning |

## 13. Azure CLI Examples

List Recovery Services Vaults:

```bash
az backup vault list \
  --resource-group DevOps-Practice-RG \
  --output table
```

Show a Recovery Services Vault:

```bash
az backup vault show \
  --name my-recovery-vault \
  --resource-group DevOps-Practice-RG
```

List protected backup items:

```bash
az backup item list \
  --resource-group DevOps-Practice-RG \
  --vault-name my-recovery-vault \
  --backup-management-type AzureIaasVM \
  --workload-type VM
```

These commands assume the vault and backup configuration already exist. Azure CLI command availability and syntax should be checked for the installed CLI version.

## 14. Interview Questions and Answers

**Q1. What is Azure Backup?**

Azure Backup is a managed service for protecting supported workloads and restoring data when required.

**Q2. What is Disaster Recovery?**

Disaster Recovery is the process of restoring applications and infrastructure after a major failure.

**Q3. What is Azure Site Recovery?**

Azure Site Recovery helps replicate supported workloads and coordinate disaster recovery.

**Q4. What is a Recovery Services Vault?**

It is an Azure resource used to manage backup and recovery data for supported workloads.

**Q5. What is RPO?**

RPO defines the maximum acceptable data loss measured in time.

**Q6. What is RTO?**

RTO defines the target time required to restore a service after an outage.

**Q7. What is the difference between backup and replication?**

Backup creates recovery copies of data or workloads. Replication maintains copies of supported workloads at another location for disaster recovery.

**Q8. Why should restore operations be tested?**

Testing confirms that backups are usable and that recovery procedures work as expected.

## 15. Practical Lab (Future)

We will perform these tasks:

1. Create a Recovery Services Vault.
2. Configure Azure VM backup.
3. Create a backup policy.
4. Run an on-demand backup.
5. Review recovery points.
6. Perform a test restore.
7. Explore Azure Site Recovery.
8. Understand failover and recovery plans.
9. Review backup and replication costs.

**Cost Warning:** Backup storage, protected instances, replication, and recovery infrastructure can generate charges. Review current Azure pricing before enabling these services.

## 16. Summary

- Azure Backup protects data and supported workloads.
- Recovery Services Vault manages supported backup operations.
- Azure Site Recovery supports disaster recovery.
- RPO defines acceptable data loss.
- RTO defines target recovery time.
- Regular restore testing is essential.

**DevOps Engineer Tip:** A production-ready DevOps engineer should understand backup policies, RPO, RTO, replication, failover, and recovery testing.
