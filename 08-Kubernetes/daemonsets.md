# Kubernetes DaemonSets

## 1. What is a DaemonSet?

A DaemonSet is a Kubernetes workload resource that ensures a copy of a specific Pod runs on each eligible Node in a Kubernetes cluster.

When a new eligible Node is added, Kubernetes automatically creates the DaemonSet Pod on that Node.

When a Node is removed, its DaemonSet Pod is also removed.

## 2. Why Do We Use DaemonSets?

DaemonSets are commonly used for cluster-wide services that need to run on individual Nodes.

Examples:

- Log collection agents
- Monitoring agents
- Node monitoring
- Network plugins
- Storage agents
- Security agents

Popular examples include:
- Fluent Bit
- Prometheus Node Exporter
- Datadog Agent
- CNI network plugins

## 3. How Does a DaemonSet Work?

Suppose a Kubernetes cluster has three eligible Nodes:

```text
Kubernetes Cluster
│
├── Node 1
│   └── Logging Agent Pod
│
├── Node 2
│   └── Logging Agent Pod
│
└── Node 3
    └── Logging Agent Pod
```

A DaemonSet ensures that each eligible Node runs a copy of the specified Pod.

## 4. DaemonSet YAML Example

Create a file named `daemonset.yaml`.

```yaml
apiVersion: apps/v1
kind: DaemonSet
metadata:
  name: nginx-daemonset
spec:
  selector:
    matchLabels:
      app: nginx-agent
  template:
    metadata:
      labels:
        app: nginx-agent
    spec:
      containers:
        - name: nginx
          image: nginx:latest
          ports:
            - containerPort: 80
```

**Note:** This is a learning example. In production, use an appropriate node-level agent rather than deploying Nginx as a node agent.

## 5. Deploy a DaemonSet

Apply the YAML file:

```bash
kubectl apply -f daemonset.yaml
```

Check DaemonSets:

```bash
kubectl get daemonsets
```

Short form:

```bash
kubectl get ds
```

Check Pods:

```bash
kubectl get pods -o wide
```

The output shows which Node is running each Pod.

## 6. Important DaemonSet Commands

Describe a DaemonSet:

```bash
kubectl describe daemonset nginx-daemonset
```

View DaemonSet YAML:

```bash
kubectl get daemonset nginx-daemonset -o yaml
```

Check DaemonSet Pods:

```bash
kubectl get pods -l app=nginx-agent -o wide
```

Delete a DaemonSet:

```bash
kubectl delete daemonset nginx-daemonset
```

## 7. DaemonSet vs Deployment

| Feature | DaemonSet | Deployment |
|---|---|---|
| Main Purpose | Run Pods on eligible Nodes | Manage application replicas |
| Pod Placement | Normally one per eligible Node | Based on scheduling |
| Scaling | Follows eligible Node count | Set replica count |
| Common Use | Monitoring and logging agents | Web applications and APIs |
| New Node | Adds a Pod automatically | Scheduler places Pods as needed |

## 8. Node Selection

DaemonSets can be configured to run only on selected Nodes using:

- nodeSelector
- Node affinity
- Taints and tolerations

Example:

```yaml
spec:
  template:
    spec:
      nodeSelector:
        kubernetes.io/os: linux
      containers:
        - name: nginx
          image: nginx:latest
```

This example selects Linux Nodes.

## 9. DaemonSet Best Practices

1. Use DaemonSets for node-level services.
2. Configure resource requests and limits.
3. Use appropriate health probes.
4. Apply node selectors or affinity when required.
5. Monitor DaemonSet rollout status.
6. Use trusted container images.
7. Apply security best practices.

## 10. Interview Questions

**Q1. What is a DaemonSet in Kubernetes?**

A DaemonSet ensures that a copy of a specified Pod runs on every eligible Node in a Kubernetes cluster.

**Q2. What happens when a new Node joins the cluster?**

Kubernetes automatically schedules a DaemonSet Pod on the new eligible Node.

**Q3. What is the difference between Deployment and DaemonSet?**

A Deployment manages a desired number of application replicas, whereas a DaemonSet ensures a Pod runs on each eligible Node.

**Q4. Can a DaemonSet run on selected Nodes only?**

Yes. Node selectors, node affinity, and taints and tolerations can control Pod placement.

**Q5. Give three real-world uses of DaemonSets.**

Log collection, node monitoring, and network plugins.

## 11. Practical Lab (For Future Practice)

1. Create a DaemonSet YAML file.
2. Deploy the DaemonSet.
3. Check the Pods using `kubectl get pods -o wide`.
4. Identify which Node runs each Pod.
5. Inspect the DaemonSet.
6. Delete the DaemonSet.

## Conclusion

DaemonSets are important Kubernetes resources for running node-level services such as monitoring, logging, networking, and security agents across eligible cluster Nodes.
