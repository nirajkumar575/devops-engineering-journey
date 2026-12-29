# Kubernetes Backup and Disaster Recovery

## 1. Introduction

Backup and Disaster Recovery (DR) are important practices for protecting Kubernetes applications and cluster data.

They help recover applications and configurations after accidental deletion, infrastructure failure, or data loss.

## 2. What is Backup?

Backup is the process of creating a copy of important data and configuration so that it can be restored later.

Kubernetes backup may include:

- Kubernetes resource definitions.
- Cluster configuration.
- Persistent Volume data.
- etcd database snapshots.
- Application configuration.
- Secrets and other important resources.

## 3. What is Disaster Recovery?

Disaster Recovery is the process of restoring services and data after a major failure.

Examples:

- Kubernetes Node failure.
- Cluster failure.
- Accidental deletion of resources.
- Storage failure.
- Data corruption.
- Infrastructure outage.

## 4. Why Kubernetes Backup is Important

Backup helps organizations:

- Recover deleted resources.
- Protect application data.
- Restore cluster configuration.
- Reduce downtime.
- Improve business continuity.
- Meet recovery requirements.

## 5. What is etcd?

etcd is a distributed key-value store used by Kubernetes to store cluster state and configuration.

It contains information such as:

- Kubernetes resources.
- Deployments.
- Services.
- ConfigMaps.
- Secrets.
- Cluster metadata.

**Important:** etcd stores Kubernetes control-plane state, but it does not contain the actual contents of application Persistent Volumes.

## 6. etcd Backup

Kubernetes administrators can create etcd snapshots to protect cluster state.

The following is an example command for an administrator working with a self-managed etcd cluster.

```bash
ETCDCTL_API=3 etcdctl snapshot save snapshot.db \
  --endpoints=https://127.0.0.1:2379 \
  --cacert=/etc/kubernetes/pki/etcd/ca.crt \
  --cert=/etc/kubernetes/pki/etcd/server.crt \
  --key=/etc/kubernetes/pki/etcd/server.key
```

Check snapshot status:

```bash
ETCDCTL_API=3 etcdctl snapshot status snapshot.db --write-out=table
```

Note: The endpoint, certificates, and permissions depend on the cluster configuration. These commands are for self-managed etcd environments, not every Kubernetes distribution.

## 7. Restore etcd Backup

A simplified example of restoring an etcd snapshot:

```bash
ETCDCTL_API=3 etcdctl snapshot restore snapshot.db \
  --data-dir=/var/lib/etcd-restore
```

Important considerations:

- Restore requires control-plane administrator access.
- Follow the recovery procedure for the specific Kubernetes distribution.
- Restore into the correct etcd configuration.
- Never overwrite a live etcd data directory without a planned recovery procedure.
- Test recovery in a separate environment before production use.

## 8. Backup Persistent Volume Data

Persistent Volumes store application data outside the lifecycle of individual Pods.

Examples include:

- Database files.
- Uploaded documents.
- Application files.
- Business records.

Backing up Kubernetes YAML definitions does not automatically back up the data stored inside Persistent Volumes.

Use storage-provider snapshots or a suitable backup solution to protect this data.

## 9. What is Velero?

Velero is an open-source backup and recovery tool for Kubernetes.

It can help back up and restore Kubernetes resources and Persistent Volume data when supported storage integrations are configured.

### Common Velero Features

- Kubernetes resource backup.
- Resource restoration.
- Scheduled backups.
- Namespace-level backups.
- Persistent Volume backup.
- Disaster recovery support.

Official documentation:

https://velero.io/docs/

## 10. Example Velero Commands

Check Velero installation:

```bash
velero version
```

Create a backup:

```bash
velero backup create development-backup \
  --include-namespaces development
```

List backups:

```bash
velero backup get
```

Describe backup:

```bash
velero backup describe development-backup
```

View backup logs:

```bash
velero backup logs development-backup
```

Restore a backup:

```bash
velero restore create development-restore \
  --from-backup development-backup
```

List restores:

```bash
velero restore get
```

Note: These commands require Velero to be installed and configured with a suitable backup storage location and any required volume snapshot or data-movement integrations.

## 11. Backup Strategy

A good Kubernetes backup strategy should include:

1. Identify critical applications and data.
2. Decide backup frequency.
3. Configure resource backups.
4. Configure Persistent Volume backups.
5. Store backups securely outside the cluster.
6. Monitor backup status.
7. Test restoration regularly.
8. Document disaster recovery procedures.

## 12. RPO and RTO

Two important disaster recovery terms are:

### Recovery Point Objective (RPO)

RPO defines the maximum acceptable amount of data loss measured in time.

Example:

If the RPO is one hour, the organization aims to limit data loss to no more than one hour of changes.

### Recovery Time Objective (RTO)

RTO defines the target time within which a service should be restored after a failure.

Example:

If the RTO is two hours, the target is to restore the service within two hours.

## 13. Backup vs Disaster Recovery

| Feature | Backup | Disaster Recovery |
|---|---|---|
| Purpose | Protect data | Restore services |
| Focus | Data and configuration copies | Recovery process |
| Activities | Create and store backups | Restore infrastructure and applications |
| Example | etcd snapshot | Recover a failed cluster |

## 14. Best Practices

- Schedule regular backups.
- Back up etcd for self-managed control planes.
- Back up Persistent Volume data separately.
- Store backups outside the primary cluster.
- Encrypt backup data.
- Restrict access to backup files.
- Monitor backup failures.
- Test restore procedures regularly.
- Document RPO and RTO.
- Maintain recovery procedures for the specific Kubernetes platform.

## 15. Common Interview Questions

**Q1. What is Kubernetes Backup?**

It is the process of protecting Kubernetes resources, configuration, and application data so they can be restored later.

**Q2. What is etcd?**

etcd is a distributed key-value store that holds Kubernetes cluster state and configuration.

**Q3. Does an etcd backup contain Persistent Volume data?**

No. Persistent Volume contents require separate data backups or storage snapshots.

**Q4. What is Velero?**

Velero is an open-source tool for backing up and restoring Kubernetes resources and supported volume data.

**Q5. What is RPO?**

RPO is the maximum acceptable amount of data loss measured in time.

**Q6. What is RTO?**

RTO is the target time for restoring a service after a failure.

**Q7. Why should backups be stored outside the cluster?**

If the cluster or its storage fails, an external backup remains available for recovery.

## 16. Practical Lab

1. Identify important Kubernetes resources.
2. Explore etcd backup concepts.
3. Learn how Persistent Volume backups work.
4. Install Velero in a suitable test cluster.
5. Configure a backup storage location.
6. Create a namespace-level backup.
7. Inspect backup status and logs.
8. Restore resources into a test environment.
9. Verify application recovery.

## Conclusion

Backup and Disaster Recovery are essential for reliable Kubernetes operations.

A strong strategy protects cluster configuration, application resources, and Persistent Volume data while ensuring that recovery procedures are regularly tested.
