# Kubernetes Cluster Autoscaling

## 1. What is Cluster Autoscaling?

Cluster Autoscaling is the process of automatically increasing or decreasing the number of worker Nodes in a Kubernetes cluster based on workload requirements and available resources.

It helps maintain application availability and optimize infrastructure costs.

## 2. Why Do We Need Cluster Autoscaling?

Imagine an application running on a Kubernetes cluster.

During normal traffic:
- Two worker Nodes are sufficient.

During high traffic:
- Existing Nodes may not have enough resources.
- New Pods may remain Pending.
- Additional Nodes may be required.

Cluster Autoscaling can help add Nodes when workloads cannot be scheduled because of insufficient resources.

When demand decreases, it can remove eligible underutilized Nodes.

## 3. How Cluster Autoscaling Works

```text
Application Workload Increases
          |
          v
New Pods Are Created
          |
          v
Pods Remain Pending
          |
          v
Cluster Autoscaler Checks Capacity
          |
          v
New Worker Node Is Added
          |
          v
Pending Pods Get Scheduled
```

When workload decreases, eligible Nodes may be removed if their workloads can safely move elsewhere.

## 4. Three Types of Kubernetes Autoscaling

Kubernetes environments commonly use three different autoscaling mechanisms.

| Autoscaler | What It Scales |
|---|---|
| HPA | Number of Pod replicas |
| VPA | CPU and memory requests of containers |
| Cluster Autoscaler | Number of worker Nodes |

### Horizontal Pod Autoscaler (HPA)

HPA increases or decreases the number of Pod replicas based on metrics such as CPU utilization.

### Vertical Pod Autoscaler (VPA)

VPA recommends or adjusts CPU and memory resource requests based on workload usage, depending on its configuration and update mode.

### Cluster Autoscaler

Cluster Autoscaler adjusts the number of Nodes when additional capacity is needed or Nodes can be safely removed.

## 5. Cluster Autoscaler Workflow

```text
Pending Pods Detected
        |
        v
Check Available Node Capacity
        |
        v
Select Suitable Node Group
        |
        v
Request Additional Node
        |
        v
Cloud Provider Creates Node
        |
        v
Node Joins Kubernetes Cluster
        |
        v
Pending Pods Are Scheduled
```

The exact process depends on the cluster platform and autoscaler implementation.

## 6. Cluster Autoscaling in Cloud Platforms

Cluster Autoscaling is commonly integrated with cloud infrastructure.

Examples:

- Azure Kubernetes Service (AKS)
- Amazon Elastic Kubernetes Service (EKS)
- Google Kubernetes Engine (GKE)

In AKS, the cluster autoscaler can manage the number of Nodes in configured Node Pools.

## 7. Example AKS Cluster Autoscaling

Enable autoscaling on an AKS Node Pool:

```bash
az aks nodepool update \
  --resource-group myResourceGroup \
  --cluster-name myAKSCluster \
  --name nodepool1 \
  --enable-cluster-autoscaler \
  --min-count 2 \
  --max-count 5
```

Replace the example resource group, cluster, and Node Pool names with your actual values.

Check Node Pools:

```bash
az aks nodepool list \
  --resource-group myResourceGroup \
  --cluster-name myAKSCluster \
  -o table
```

Disable cluster autoscaling:

```bash
az aks nodepool update \
  --resource-group myResourceGroup \
  --cluster-name myAKSCluster \
  --name nodepool1 \
  --disable-cluster-autoscaler
```

Note: AKS autoscaler settings and supported configurations depend on the cluster version and Node Pool configuration.

## 8. Important Kubernetes Commands

Check Nodes:

```bash
kubectl get nodes
```

Check Pods:

```bash
kubectl get pods -o wide
```

Check Pending Pods:

```bash
kubectl get pods --field-selector=status.phase=Pending
```

Describe a Pending Pod:

```bash
kubectl describe pod POD_NAME
```

Check Node resource usage:

```bash
kubectl top nodes
```

Check Pod resource usage:

```bash
kubectl top pods
```

Note: The `kubectl top` commands require a working Metrics Server or compatible metrics provider.

## 9. Cluster Autoscaler vs HPA

| Feature | HPA | Cluster Autoscaler |
|---|---|---|
| Scaling Target | Pods | Nodes |
| Main Purpose | Adjust application replicas | Adjust cluster capacity |
| Trigger | Metrics and configured scaling rules | Unschedulable Pods and removable Nodes |
| Example | 2 Pods to 5 Pods | 2 Nodes to 3 Nodes |

Both mechanisms can work together.

For example, HPA creates additional Pods, and Cluster Autoscaler adds Nodes when existing capacity is insufficient.

## 10. Best Practices

1. Set appropriate minimum and maximum Node counts.
2. Configure Pod resource requests and limits.
3. Monitor Pending Pods.
4. Combine HPA with Cluster Autoscaler when appropriate.
5. Use Pod Disruption Budgets for availability-sensitive workloads.
6. Check whether workloads can be moved safely before Node removal.
7. Monitor cloud infrastructure costs.
8. Test scaling behavior before production deployment.
9. Ensure enough capacity for critical workloads.

## 11. Interview Questions

**Q1. What is Cluster Autoscaling?**

It automatically adjusts the number of worker Nodes based on workload and capacity requirements.

**Q2. What is the difference between HPA and Cluster Autoscaler?**

HPA scales Pod replicas, while Cluster Autoscaler scales worker Nodes.

**Q3. When does Cluster Autoscaler add a Node?**

It can add a Node when Pods cannot be scheduled because existing cluster capacity is insufficient and a suitable Node can resolve the scheduling problem.

**Q4. Can Cluster Autoscaler reduce the number of Nodes?**

Yes. It can remove eligible underutilized Nodes when workloads can be safely moved.

**Q5. What is a Node Pool in AKS?**

A Node Pool is a group of Kubernetes Nodes with a common configuration managed together in an AKS cluster.

**Q6. Can HPA and Cluster Autoscaler work together?**

Yes. HPA scales Pods, and Cluster Autoscaler can add Nodes when the additional Pods need more capacity.

## 12. Practical Lab (For Future Practice)

1. Create an AKS cluster with a suitable Node Pool.
2. Enable Cluster Autoscaler.
3. Configure minimum and maximum Node counts.
4. Deploy an application.
5. Observe Pod and Node scaling.
6. Check Pending Pods.
7. Monitor infrastructure costs.
8. Disable autoscaling when it is no longer needed.

## Conclusion

Cluster Autoscaling helps Kubernetes manage infrastructure capacity automatically. It is especially useful in cloud environments where application workloads change over time.
