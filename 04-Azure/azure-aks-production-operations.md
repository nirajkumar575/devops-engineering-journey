# Azure Kubernetes Service (AKS) Production Operations

## 1. What Is Azure Kubernetes Service?

Azure Kubernetes Service (AKS) is a managed Kubernetes service provided by Microsoft Azure.

It helps organizations deploy, manage, and scale containerized applications using Kubernetes.

Azure manages important parts of the Kubernetes control plane, while customers remain responsible for configuring and operating their workloads and node infrastructure.

## 2. AKS Architecture

```text
                  Users
                    |
                    v
              Load Balancer
                    |
                    v
             Kubernetes Service
                    |
                    v
               AKS Cluster
                    |
          +---------+---------+
          |                   |
          v                   v
       Node 1               Node 2
          |                   |
      +---+---+           +---+---+
      |       |           |       |
      v       v           v       v
     Pod     Pod         Pod     Pod
```

An AKS cluster contains:

- Control plane: Manages Kubernetes cluster operations.
- Node pools: Groups of worker nodes.
- Nodes: Machines that run workloads.
- Pods: Smallest deployable Kubernetes units.
- Services: Provide stable network access to workloads.

## 3. AKS Production Requirements

A production AKS environment should consider:

| Area | Requirement |
|---|---|
| Availability | Multiple nodes and suitable zone configuration |
| Security | RBAC, network policies, and identity controls |
| Scaling | Cluster Autoscaler and HPA |
| Monitoring | Azure Monitor and Container Insights |
| Networking | Suitable CNI and network design |
| Storage | Persistent Volumes and backups |
| Deployment | Automated CI/CD |
| Disaster Recovery | Tested recovery procedures |

## 4. Node Pools

A node pool is a group of nodes with similar configuration.

AKS supports different node pool types, including:

- System node pools: Run critical system workloads.
- User node pools: Run application workloads.

Example:

```text
                 AKS Cluster
                      |
              +-------+-------+
              |               |
              v               v
         System Pool      User Pool
              |               |
              v               v
        System Pods     Application Pods
```

Production best practices:

- Keep system workloads separate from application workloads when appropriate.
- Select suitable VM sizes.
- Use multiple nodes for availability.
- Plan upgrades carefully.
- Monitor node resource usage.

## 5. High Availability in AKS

High availability reduces the impact of infrastructure failures.

Important practices:

- Use multiple worker nodes.
- Spread workloads across availability zones where supported.
- Configure multiple application replicas.
- Use readiness and liveness probes.
- Configure Pod Disruption Budgets.
- Use suitable load balancing.
- Test node and application failures.

Example:

```text
             Application Traffic
                     |
                     v
              Kubernetes Service
                     |
          +----------+----------+
          |          |          |
          v          v          v
        Pod 1      Pod 2      Pod 3
          |          |          |
          +----------+----------+
                     |
                Application
```

## 6. Scaling in AKS

AKS supports different scaling mechanisms.

### Horizontal Pod Autoscaler (HPA)

HPA automatically changes the number of application pod replicas based on configured metrics.

Example:

```text
Low Traffic  -> 2 Pods
Medium Traffic -> 4 Pods
High Traffic -> 8 Pods
```

### Cluster Autoscaler

Cluster Autoscaler adjusts the number of nodes when workloads cannot be scheduled or when nodes are underutilized.

### Vertical Pod Autoscaler (VPA)

VPA helps recommend or adjust CPU and memory requests for containers, depending on its configuration.

| Scaling Type | What It Scales |
|---|---|
| HPA | Pod replicas |
| Cluster Autoscaler | Worker nodes |
| VPA | Pod resource requests and limits |

## 7. AKS Security Best Practices

Production AKS security should include:

- Integrate Microsoft Entra ID.
- Use Kubernetes RBAC.
- Apply least-privilege access.
- Use Managed Identity or Workload Identity.
- Store secrets securely.
- Use network policies.
- Scan container images.
- Keep Kubernetes versions supported.
- Restrict public API server access where required.
- Enable appropriate security monitoring.

## 8. Monitoring AKS

Azure Monitor and Container Insights help monitor AKS clusters.

Important metrics:

| Metric | Purpose |
|---|---|
| Node CPU | CPU utilization |
| Node Memory | Memory utilization |
| Pod Restarts | Container stability |
| Pod Status | Workload health |
| Node Status | Node availability |
| Network Traffic | Network performance |
| Container Logs | Application troubleshooting |

Other useful tools:

- Prometheus
- Grafana
- Azure Monitor
- Log Analytics
- Kubernetes Events

## 9. AKS Upgrade Management

Kubernetes clusters need regular upgrades to supported versions.

A safe upgrade process:

1. Check the supported Kubernetes versions.
2. Review release notes.
3. Test application compatibility.
4. Check node pool capacity.
5. Upgrade the control plane.
6. Upgrade node pools.
7. Verify application health.
8. Monitor errors and performance.

Important: Upgrade behavior and supported upgrade paths depend on the AKS version and configuration.

## 10. AKS Backup and Disaster Recovery

A production environment needs a recovery plan.

Important areas:

- Back up persistent application data.
- Protect Kubernetes resources.
- Store application manifests in Git.
- Keep container images in a registry.
- Document cluster configuration.
- Test restoration procedures.
- Plan for regional failures.

Azure Backup for AKS can help protect supported Kubernetes resources and persistent volumes. Validate its current feature and storage support before implementation.

## 11. AKS Troubleshooting Commands

Check cluster information:

```bash
kubectl cluster-info
```

List nodes:

```bash
kubectl get nodes
```

List pods:

```bash
kubectl get pods -A
```

Check pod details:

```bash
kubectl describe pod <pod-name>
```

Check application logs:

```bash
kubectl logs <pod-name>
```

Check recent events:

```bash
kubectl get events -A --sort-by=.metadata.creationTimestamp
```

Check resource usage when Metrics Server is available:

```bash
kubectl top nodes
```

```bash
kubectl top pods -A
```

## 12. AKS CI/CD Workflow

A typical production deployment workflow:

```text
Developer
    |
    v
GitHub Repository
    |
    v
GitHub Actions
    |
    v
Build and Test
    |
    v
Build Docker Image
    |
    v
Push to Azure Container Registry
    |
    v
Deploy to AKS
    |
    v
Health Checks
    |
    v
Monitoring
```

A DevOps Engineer should understand:

- Kubernetes manifests.
- Helm charts.
- Container registries.
- Deployment strategies.
- Pipeline authentication.
- Secrets management.
- Rollbacks.
- Monitoring and alerting.

## 13. Common Production Problems

| Problem | Possible Cause |
|---|---|
| Pod CrashLoopBackOff | Application startup failure |
| ImagePullBackOff | Registry authentication or image issue |
| Pending Pods | Insufficient resources or scheduling constraints |
| Node NotReady | Node or infrastructure issue |
| Service unavailable | Service, endpoint, or networking issue |
| High CPU usage | Application load or inefficient code |
| Deployment failure | Invalid manifests or configuration |

## 14. DevOps Engineer Responsibilities

An AKS DevOps Engineer may:

- Provision AKS using Terraform or Bicep.
- Manage node pools.
- Configure cluster networking.
- Deploy applications using Helm.
- Configure autoscaling.
- Manage cluster upgrades.
- Implement security policies.
- Monitor cluster health.
- Troubleshoot production incidents.
- Maintain CI/CD pipelines.

## 15. Interview Questions

**Q1. What is AKS?**

AKS is Microsoft's managed Kubernetes service for deploying and managing containerized applications.

**Q2. What is a node pool?**

A node pool is a group of Kubernetes nodes with similar configuration.

**Q3. What is HPA?**

Horizontal Pod Autoscaler automatically adjusts the number of pod replicas based on configured metrics.

**Q4. What is Cluster Autoscaler?**

It adjusts the number of cluster nodes according to workload scheduling requirements and node utilization.

**Q5. What is the difference between HPA and Cluster Autoscaler?**

HPA scales application pods, while Cluster Autoscaler scales worker nodes.

**Q6. How do you troubleshoot a failing pod?**

Use `kubectl get pods`, `kubectl describe pod`, `kubectl logs`, and Kubernetes events.

**Q7. How do you secure AKS?**

Use RBAC, Microsoft Entra ID, workload identity, network policies, secure secrets management, and image scanning.

**Q8. Why are readiness probes important?**

They help Kubernetes determine whether an application container is ready to receive traffic.

## 16. Future Practical Lab

In a future lab, we will:

1. Review AKS architecture.
2. Create an AKS cluster.
3. Deploy a containerized application.
4. Configure multiple replicas.
5. Set up HPA.
6. Configure monitoring.
7. Practice pod troubleshooting.
8. Explore cluster upgrades.
9. Configure a CI/CD deployment pipeline.

**Cost Warning:** AKS worker nodes, load balancers, disks, networking, monitoring, and other supporting resources may incur charges. Check pricing before creating a cluster and delete unused resources after practice.

## Conclusion

AKS Production Operations is an important skill for Azure DevOps Engineers.

A DevOps Engineer should understand Kubernetes operations, scaling, security, monitoring, upgrades, troubleshooting, and disaster recovery.
