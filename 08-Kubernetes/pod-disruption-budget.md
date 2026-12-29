# Kubernetes Pod Disruption Budget (PDB)

## 1. What is a Pod Disruption Budget?

A Pod Disruption Budget (PDB) is a Kubernetes resource that helps maintain application availability during voluntary disruptions.

It defines how many Pods can be unavailable at the same time, or how many Pods must remain available.

Examples of voluntary disruptions:
- Draining a Node for maintenance.
- Upgrading worker Nodes.
- Removing a Node from a cluster.
- Performing planned infrastructure maintenance.

## 2. Why Do We Need PDB?

Imagine an application running with five replicas.

During Node maintenance, Kubernetes may need to evict some Pods.

Without a suitable PDB, too many replicas could become unavailable at once.

A PDB can limit voluntary evictions to help protect application availability.

## 3. How PDB Works

Example:

```text
Application: 5 Replicas

Pod 1 → Running
Pod 2 → Running
Pod 3 → Running
Pod 4 → Running
Pod 5 → Running

PDB:
Minimum Available = 4

Only 1 Pod can be voluntarily disrupted
while the budget is satisfied.
```

## 4. Create a Deployment

Example Deployment:

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: web-app
spec:
  replicas: 5
  selector:
    matchLabels:
      app: web-app
  template:
    metadata:
      labels:
        app: web-app
    spec:
      containers:
        - name: nginx
          image: nginx:latest
          ports:
            - containerPort: 80
```

## 5. Create a Pod Disruption Budget

Create a file named `pdb.yaml`.

```yaml
apiVersion: policy/v1
kind: PodDisruptionBudget
metadata:
  name: web-app-pdb
spec:
  minAvailable: 4
  selector:
    matchLabels:
      app: web-app
```

This PDB requires at least four selected Pods to remain available during voluntary disruptions.

## 6. Apply the Configuration

Deploy the application:

```bash
kubectl apply -f deployment.yaml
```

Apply the PDB:

```bash
kubectl apply -f pdb.yaml
```

Check PDB:

```bash
kubectl get pdb
```

Describe PDB:

```bash
kubectl describe pdb web-app-pdb
```

## 7. minAvailable vs maxUnavailable

Kubernetes supports two important PDB settings.

| Setting | Meaning |
|---|---|
| minAvailable | Minimum number or percentage of selected Pods that must remain available |
| maxUnavailable | Maximum number or percentage of selected Pods that can be unavailable |

Example using `maxUnavailable`:

```yaml
apiVersion: policy/v1
kind: PodDisruptionBudget
metadata:
  name: web-app-pdb
spec:
  maxUnavailable: 1
  selector:
    matchLabels:
      app: web-app
```

Important: Use either `minAvailable` or `maxUnavailable`, not both in the same PDB.

## 8. What is a Voluntary Disruption?

A voluntary disruption is a planned action that can interrupt running Pods.

Examples:
- `kubectl drain`
- Node maintenance.
- Node upgrades.
- Cluster maintenance.

PDBs protect against supported voluntary evictions. They do not prevent involuntary disruptions such as unexpected hardware failure or sudden Node crashes.

## 9. Important Kubernetes Commands

Check PDB resources:

```bash
kubectl get pdb
```

Describe PDB:

```bash
kubectl describe pdb web-app-pdb
```

Check Pods:

```bash
kubectl get pods -o wide
```

Check Nodes:

```bash
kubectl get nodes
```

Drain a Node for maintenance:

```bash
kubectl drain worker-node-1 --ignore-daemonsets
```

Make the Node schedulable again:

```bash
kubectl uncordon worker-node-1
```

Note: `kubectl drain` can be blocked by a PDB if the eviction would violate its budget. Review the impact before performing maintenance.

## 10. Important PDB Fields

| Field | Purpose |
|---|---|
| minAvailable | Minimum selected Pods that must remain available |
| maxUnavailable | Maximum selected Pods that can be unavailable |
| selector | Selects the Pods protected by the PDB |
| disruptionsAllowed | Number of additional voluntary disruptions currently allowed |

## 11. PDB Best Practices

1. Configure PDBs for critical applications.
2. Run enough replicas to support maintenance.
3. Use appropriate readiness probes.
4. Monitor disruptionsAllowed.
5. Test Node maintenance procedures.
6. Avoid setting minAvailable equal to all replicas unless you intentionally want to block voluntary evictions.
7. Remember that PDBs do not guarantee protection from hardware failures.
8. Review PDBs before cluster upgrades.

## 12. Interview Questions

**Q1. What is a Pod Disruption Budget?**

A PDB controls the number of selected Pods that can be voluntarily disrupted at the same time.

**Q2. Why do we use PDB?**

To help maintain application availability during planned maintenance and Node operations.

**Q3. What is minAvailable?**

It specifies the minimum number or percentage of selected Pods that must remain available.

**Q4. What is maxUnavailable?**

It specifies the maximum number or percentage of selected Pods that can be unavailable.

**Q5. Does PDB protect against Node failure?**

No. PDB primarily controls supported voluntary disruptions, not unexpected failures.

**Q6. Which command drains a Node?**

`kubectl drain NODE_NAME --ignore-daemonsets`

## 13. Practical Lab (For Future Practice)

1. Create a Deployment with five replicas.
2. Create a PDB with minAvailable set to four.
3. Check the PDB status.
4. Inspect disruptionsAllowed.
5. Practice Node drain in a test cluster.
6. Observe how the PDB affects Pod eviction.
7. Uncordon the Node after maintenance.

## Conclusion

Pod Disruption Budgets help DevOps Engineers maintain application availability during planned Kubernetes maintenance and infrastructure operations.
