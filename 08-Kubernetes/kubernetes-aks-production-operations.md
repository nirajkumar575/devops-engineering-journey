# Kubernetes AKS Production Operations

## 1. Introduction

Azure Kubernetes Service (AKS) Production Operations involves managing, monitoring, securing, scaling, and maintaining Kubernetes clusters running production applications.

DevOps Engineers are responsible for ensuring that AKS workloads remain:

- Highly available.
- Secure.
- Scalable.
- Reliable.
- Cost-efficient.
- Easy to monitor and troubleshoot.

Production AKS management requires proper planning, automation, monitoring, and operational procedures.

## 2. AKS Production Architecture

A production AKS environment typically includes:

- Azure Kubernetes Service.
- Managed Control Plane.
- System Node Pool.
- User Node Pools.
- Azure Container Registry.
- Azure Virtual Network.
- Azure Load Balancer.
- Azure Key Vault.
- Azure Monitor.
- Log Analytics Workspace.
- Azure DevOps or GitHub Actions.

Architecture:

```text
                 Developers
                      |
                      v
              Azure Repos / GitHub
                      |
                      v
                CI/CD Pipeline
                      |
                      v
                     ACR
                      |
                      v
               Azure Kubernetes
                   Service
                      |
          +-----------+-----------+
          |                       |
          v                       v
     System Node Pool       User Node Pool
          |                       |
          v                       v
   System Workloads       Application Pods
                                  |
                                  v
                           Kubernetes Service
                                  |
                                  v
                            Load Balancer
                                  |
                                  v
                              End Users

          Azure Monitor and Log Analytics
                    |
                    v
              Monitoring and Alerts
```

## 3. High Availability in AKS

High Availability (HA) means keeping applications available even when infrastructure components fail.

Important practices:

- Use multiple application replicas.
- Distribute workloads across availability zones where supported.
- Use appropriate node pool configurations.
- Configure Pod anti-affinity or topology spread constraints.
- Configure readiness and liveness probes.
- Use a reliable ingress or load-balancing solution.
- Plan for node and zone failures.

Example Deployment with three replicas:

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: production-app
spec:
  replicas: 3
  selector:
    matchLabels:
      app: production-app
  template:
    metadata:
      labels:
        app: production-app
    spec:
      containers:
        - name: production-app
          image: myregistry.azurecr.io/production-app:v1
          ports:
            - containerPort: 8080
```

Multiple replicas improve availability, but they do not guarantee high availability by themselves. Workloads should also be distributed across failure domains.

## 4. AKS Autoscaling

Autoscaling automatically adjusts resources based on application demand.

AKS supports different scaling approaches.

### Horizontal Pod Autoscaler (HPA)

HPA automatically changes the number of Pod replicas based on metrics.

Example:

```bash
kubectl autoscale deployment production-app \
  --cpu-percent=70 \
  --min=2 \
  --max=10
```

Check HPA:

```bash
kubectl get hpa
```

### Cluster Autoscaler

Cluster Autoscaler adjusts the number of worker nodes based on scheduling requirements.

Example:

```bash
az aks update \
  --resource-group Production-RG \
  --name production-aks \
  --enable-cluster-autoscaler \
  --min-count 2 \
  --max-count 5
```

### Vertical Pod Autoscaler (VPA)

VPA helps recommend or adjust CPU and memory requests for containers.

It can be useful when workloads need changing resource requirements.

Important: HPA, VPA, and Cluster Autoscaler should be configured carefully. Avoid conflicting autoscaling policies on the same workload.

## 5. AKS Node Pool Management

Node pools are important for separating and managing workloads.

Common node pool configurations:

- System Node Pool.
- User Node Pool.
- Dedicated application node pools.
- Different VM sizes for different workloads.
- Availability zone configurations.

List node pools:

```bash
az aks nodepool list \
  --resource-group Production-RG \
  --cluster-name production-aks \
  --output table
```

Scale a node pool:

```bash
az aks nodepool scale \
  --resource-group Production-RG \
  --cluster-name production-aks \
  --name userpool \
  --node-count 3
```

Add a node pool:

```bash
az aks nodepool add \
  --resource-group Production-RG \
  --cluster-name production-aks \
  --name userpool2 \
  --node-count 2 \
  --mode User
```

Production considerations:

- Maintain enough capacity for workloads.
- Use appropriate VM sizes.
- Distribute nodes across zones where appropriate.
- Configure autoscaling carefully.
- Plan node upgrades and maintenance.

## 6. AKS Upgrade Management

Kubernetes clusters must be upgraded to supported versions to receive security updates and maintain compatibility.

Before upgrading:

1. Check current Kubernetes version.
2. Review supported upgrade versions.
3. Check deprecated Kubernetes APIs.
4. Verify application compatibility.
5. Review Pod Disruption Budgets.
6. Confirm sufficient node capacity.
7. Plan a maintenance window.
8. Prepare rollback or recovery procedures.

Check current AKS version:

```bash
az aks show \
  --resource-group Production-RG \
  --name production-aks \
  --query kubernetesVersion \
  --output tsv
```

Check available upgrade versions:

```bash
az aks get-upgrades \
  --resource-group Production-RG \
  --name production-aks \
  --output table
```

Upgrade the control plane:

```bash
az aks upgrade \
  --resource-group Production-RG \
  --name production-aks \
  --kubernetes-version VERSION \
  --yes
```

Upgrade node pool:

```bash
az aks nodepool upgrade \
  --resource-group Production-RG \
  --cluster-name production-aks \
  --name userpool \
  --kubernetes-version VERSION
```

Replace `VERSION` with a supported version returned by the upgrade command.

Important: AKS upgrades can cause workload disruption. Use maintenance windows, appropriate Pod Disruption Budgets, and tested application recovery procedures.

## 7. Pod Disruption Budgets (PDB)

Pod Disruption Budgets help maintain application availability during voluntary disruptions.

Example:

```yaml
apiVersion: policy/v1
kind: PodDisruptionBudget
metadata:
  name: production-app-pdb
spec:
  minAvailable: 2
  selector:
    matchLabels:
      app: production-app
```

This configuration requires at least two matching Pods to remain available during supported voluntary disruptions.

PDBs do not prevent every type of outage, such as unexpected node failures.

## 8. AKS Security Management

Production AKS clusters require strong security controls.

Important practices:

- Use Microsoft Entra ID integration.
- Apply Kubernetes RBAC.
- Use managed identities.
- Restrict API server access.
- Prefer private cluster configuration when required.
- Secure container images.
- Use Azure Key Vault for sensitive information.
- Configure Network Policies.
- Enable audit logging.
- Keep Kubernetes versions updated.

Check AKS security configuration:

```bash
az aks show \
  --resource-group Production-RG \
  --name production-aks \
  --output json
```

Review identity, networking, API server access, and security-related settings.

## 9. AKS Secrets Management

Application credentials should not be stored directly in source code or container images.

Common options:

- Kubernetes Secrets.
- Azure Key Vault.
- Azure Key Vault Provider for Secrets Store CSI Driver.
- Workload Identity.

Best practices:

- Restrict Secret access using RBAC.
- Enable encryption at rest.
- Rotate credentials regularly.
- Avoid printing secrets in pipeline logs.
- Use managed identities where possible.
- Never commit production credentials to Git.

## 10. AKS Monitoring with Azure Monitor

Azure Monitor helps monitor AKS infrastructure and application workloads.

Important monitoring capabilities:

- Cluster health.
- Node resource utilization.
- Pod resource utilization.
- Container logs.
- Kubernetes events.
- Application performance.
- Alerting.

Example: Enable Azure Monitor metrics for an existing AKS cluster.

```bash
az aks update \
  --resource-group Production-RG \
  --name production-aks \
  --azure-monitor-metrics
```

Check the cluster:

```bash
az aks show \
  --resource-group Production-RG \
  --name production-aks \
  --output table
```

Note: Monitoring configuration and available features depend on the AKS and Azure Monitor setup. Log collection may require additional configuration and can incur charges.

## 11. AKS Backup and Disaster Recovery

Backup and Disaster Recovery (DR) help restore applications and data after failures.

Important considerations:

- Application data backup.
- Persistent Volume backup.
- Kubernetes configuration backup.
- Database backup.
- Cluster configuration documentation.
- Recovery testing.
- Regional disaster recovery planning.

Common approaches:

- Azure Backup for supported AKS backup scenarios.
- Velero for Kubernetes resource and supported volume backup workflows.
- Azure Storage for backup storage.
- Azure SQL automated backups for supported database configurations.

Important: A Kubernetes manifest backup alone does not protect application data stored in persistent volumes or external databases.

A production backup strategy should define:

- Recovery Point Objective (RPO).
- Recovery Time Objective (RTO).
- Backup frequency.
- Retention policy.
- Recovery testing procedure.

## 12. AKS Networking Operations

Production networking should provide secure and reliable communication.

Important components:

- Azure Virtual Network.
- Subnets.
- Network Security Groups.
- Azure Load Balancer.
- Ingress Controller or Gateway.
- Network Policies.
- Private Endpoints.
- Private DNS.

Best practices:

- Restrict unnecessary inbound traffic.
- Use private networking where required.
- Secure communication between workloads.
- Monitor network connectivity.
- Plan IP address capacity.
- Use appropriate DNS configurations.

## 13. AKS Cost Optimization

AKS infrastructure can generate charges for compute, storage, networking, and monitoring services.

Cost optimization practices:

- Choose appropriate VM sizes.
- Use Cluster Autoscaler.
- Remove unused node pools.
- Monitor CPU and memory utilization.
- Use appropriate scaling limits.
- Clean up unused disks and public IPs.
- Review Azure Monitor ingestion costs.
- Use reservations or savings plans when appropriate.
- Monitor costs regularly.

Useful command:

```bash
az aks nodepool list \
  --resource-group Production-RG \
  --cluster-name production-aks \
  --output table
```

Review node pool sizes and scaling configurations regularly.

## 14. AKS Troubleshooting

Common production issues:

### Pod CrashLoopBackOff

Check:

```bash
kubectl get pods -A
kubectl logs POD_NAME --previous
kubectl describe pod POD_NAME
```

### Node NotReady

Check:

```bash
kubectl get nodes
kubectl describe node NODE_NAME
```

### ImagePullBackOff

Check:

```bash
kubectl describe pod POD_NAME
```

Verify image name, registry access, and identity permissions.

### High CPU Usage

Check:

```bash
kubectl top nodes
kubectl top pods -A
```

### Deployment Failure

Check:

```bash
kubectl rollout status deployment/DEPLOYMENT_NAME
kubectl describe deployment DEPLOYMENT_NAME
```

Use application logs, events, Azure Monitor, and Kubernetes resource descriptions to identify the root cause.

## 15. Production Operations Checklist

- [ ] Use a supported Kubernetes version.
- [ ] Configure appropriate node pools.
- [ ] Enable suitable availability configurations.
- [ ] Configure application replicas.
- [ ] Configure readiness and liveness probes.
- [ ] Set CPU and memory requests and limits.
- [ ] Configure autoscaling where appropriate.
- [ ] Secure API server access.
- [ ] Apply least-privilege RBAC.
- [ ] Secure container images.
- [ ] Protect application secrets.
- [ ] Configure monitoring and alerts.
- [ ] Centralize application logs.
- [ ] Configure backup and recovery.
- [ ] Test disaster recovery procedures.
- [ ] Monitor Azure costs.
- [ ] Document operational procedures.

## 16. Real-World DevOps Scenario

**Scenario:** An e-commerce company runs its production application on AKS.

During a high-traffic sale, the application experiences increased traffic.

The DevOps Engineer performs the following operations:

1. Uses HPA to increase application Pod replicas.
2. Uses Cluster Autoscaler to add worker nodes when required.
3. Monitors CPU and memory using Azure Monitor.
4. Checks application logs for errors.
5. Ensures Pods are distributed across available nodes and zones.
6. Uses readiness probes to prevent unhealthy Pods from receiving traffic.
7. Monitors alerts for unusual application behavior.
8. Reviews costs after the high-traffic period.

This approach helps maintain application availability during changing traffic conditions.

## 17. Interview Questions

**Q1. What is AKS High Availability?**

It is the practice of designing AKS infrastructure and applications to remain available during failures.

**Q2. What is HPA?**

Horizontal Pod Autoscaler automatically changes the number of Pod replicas based on metrics.

**Q3. What is Cluster Autoscaler?**

It automatically adjusts the number of Kubernetes worker nodes according to scheduling requirements.

**Q4. What is VPA?**

Vertical Pod Autoscaler helps recommend or adjust container resource requests.

**Q5. What is a Pod Disruption Budget?**

PDB specifies the minimum available or maximum unavailable Pods during supported voluntary disruptions.

**Q6. Why are AKS upgrades important?**

They provide supported Kubernetes versions, security updates, and compatibility improvements.

**Q7. How do you monitor AKS?**

Azure Monitor, Prometheus, Grafana, and Log Analytics can be used for monitoring.

**Q8. What is Disaster Recovery?**

Disaster Recovery is the process of restoring applications and data after major failures.

**Q9. What is RPO?**

Recovery Point Objective defines the maximum acceptable amount of data loss measured in time.

**Q10. What is RTO?**

Recovery Time Objective defines the target time for restoring a service after a disruption.

**Q11. How do you troubleshoot a NotReady node?**

Use `kubectl describe node` and investigate node conditions, resource pressure, networking, and kubelet health.

**Q12. How can you reduce AKS costs?**

Use appropriate VM sizes, autoscaling, resource optimization, and regular cleanup of unused resources.

## 18. Conclusion

AKS Production Operations require knowledge of high availability, autoscaling, upgrades, networking, security, monitoring, backup, disaster recovery, and cost optimization.

DevOps Engineers should understand these operational practices to maintain secure, scalable, and reliable Kubernetes environments on Azure.
