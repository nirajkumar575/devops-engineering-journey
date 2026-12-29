# Kubernetes Affinity and Anti-Affinity

## 1. What is Pod Affinity?

Pod Affinity is a Kubernetes scheduling feature that helps control where Pods should run based on the labels of other Pods.

It allows Kubernetes to schedule related Pods close to each other.

Example:

- Application Pod should run near its Redis Pod.
- Frontend Pod should run near its Backend Pod.

## 2. What is Pod Anti-Affinity?

Pod Anti-Affinity tells Kubernetes to avoid scheduling a Pod near another Pod that matches specified labels.

Example:

- Do not run two database replicas on the same Node.
- Distribute application replicas across different Nodes.

This improves availability and reduces the impact of Node failures.

## 3. Types of Affinity Rules

Kubernetes provides three major scheduling placement mechanisms:

| Type | Purpose |
|---|---|
| Node Affinity | Select Nodes based on Node labels |
| Pod Affinity | Place Pods near matching Pods |
| Pod Anti-Affinity | Keep Pods away from matching Pods |

## 4. Node Affinity

Node Affinity allows you to schedule Pods on Nodes with specific labels.

Example:

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: nginx-affinity
spec:
  affinity:
    nodeAffinity:
      requiredDuringSchedulingIgnoredDuringExecution:
        nodeSelectorTerms:
          - matchExpressions:
              - key: kubernetes.io/os
                operator: In
                values:
                  - linux
  containers:
    - name: nginx
      image: nginx:latest
```

This Pod requires a Node with the label `kubernetes.io/os=linux`.

## 5. Pod Affinity

Pod Affinity allows a Pod to be scheduled in the same topology domain as matching Pods.

Example:

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: app-pod
  labels:
    app: frontend
spec:
  affinity:
    podAffinity:
      requiredDuringSchedulingIgnoredDuringExecution:
        - labelSelector:
            matchLabels:
              app: backend
          topologyKey: kubernetes.io/hostname
  containers:
    - name: nginx
      image: nginx:latest
```

This Pod requires a matching backend Pod on the same Node.

## 6. Pod Anti-Affinity

Pod Anti-Affinity helps distribute Pods across different Nodes.

Example:

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: app-pod
  labels:
    app: frontend
spec:
  affinity:
    podAntiAffinity:
      requiredDuringSchedulingIgnoredDuringExecution:
        - labelSelector:
            matchLabels:
              app: frontend
          topologyKey: kubernetes.io/hostname
  containers:
    - name: nginx
      image: nginx:latest
```

This Pod avoids Nodes that already have a matching frontend Pod.

## 7. Required vs Preferred Rules

Kubernetes supports two important rule types:

| Rule | Meaning |
|---|---|
| requiredDuringSchedulingIgnoredDuringExecution | Must satisfy the rule during scheduling |
| preferredDuringSchedulingIgnoredDuringExecution | Try to satisfy the rule, but it is not mandatory |

Important:

`IgnoredDuringExecution` means Kubernetes does not automatically evict an already-running Pod if labels later change and the rule is no longer satisfied.

## 8. Topology Key

A topology key defines the domain in which Kubernetes evaluates Pod placement.

Examples:

```text
kubernetes.io/hostname
topology.kubernetes.io/zone
topology.kubernetes.io/region
```

- hostname: Same or different Node.
- zone: Same or different Availability Zone.
- region: Same or different Region.

## 9. Important Kubernetes Commands

Check Nodes:

```bash
kubectl get nodes --show-labels
```

Add a label to a Node:

```bash
kubectl label nodes worker-node-1 environment=production
```

Check Node labels:

```bash
kubectl get nodes --show-labels
```

Describe a Pod:

```bash
kubectl describe pod app-pod
```

Check scheduling events:

```bash
kubectl get events --sort-by=.metadata.creationTimestamp
```

## 10. Best Practices

1. Use Node Affinity for hardware or environment requirements.
2. Use Pod Anti-Affinity for distributing replicas.
3. Prefer soft rules when strict placement is unnecessary.
4. Use topology spread constraints when even distribution is the main goal.
5. Avoid overly restrictive scheduling rules.
6. Monitor Pending Pods and scheduling events.
7. Consider Node availability across multiple zones.

## 11. Interview Questions

**Q1. What is Node Affinity?**

Node Affinity controls Pod placement based on labels assigned to Kubernetes Nodes.

**Q2. What is Pod Affinity?**

Pod Affinity schedules Pods near other Pods that match specified labels.

**Q3. What is Pod Anti-Affinity?**

Pod Anti-Affinity prevents Pods from being scheduled in the same topology domain as matching Pods, according to the configured rule.

**Q4. What is the difference between required and preferred affinity?**

Required rules are mandatory for scheduling. Preferred rules are scheduling preferences.

**Q5. What is topologyKey?**

It specifies the topology domain, such as a Node, zone, or region, used when evaluating affinity rules.

**Q6. Why is Pod Anti-Affinity useful?**

It helps distribute replicas across Nodes or zones, improving application availability.

## 12. Practical Lab (For Future Practice)

1. Create labels on Kubernetes Nodes.
2. Create a Pod using Node Affinity.
3. Verify the scheduled Node.
4. Create Pods using Pod Affinity.
5. Test Pod Anti-Affinity.
6. Inspect scheduling events.
7. Compare required and preferred rules.

## Conclusion

Affinity and Anti-Affinity are Kubernetes scheduling mechanisms that help control Pod placement, improve availability, and organize workloads across Nodes and zones.
