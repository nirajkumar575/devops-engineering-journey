# Kubernetes Pods and Deployments

## 1. What is a Kubernetes Pod?

A Pod is the smallest deployable unit in Kubernetes.

A Pod can contain one or more containers that share network and storage resources.

## 2. Features of Pods

- Runs one or more containers.
- Shares network resources between containers.
- Can use shared storage volumes.
- Has its own IP address.
- Is managed by Kubernetes.

## 3. What is a Kubernetes Deployment?

A Deployment is a Kubernetes resource that manages application Pods.

It maintains the desired number of replicas and supports rolling updates and rollbacks.

## 4. What is a ReplicaSet?

A ReplicaSet ensures that a specified number of identical Pods are running.

Deployments manage ReplicaSets to maintain the desired application state.

## 5. Pod YAML Example

Create a file named `pod.yaml`.

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: nginx-pod
  labels:
    app: nginx
spec:
  containers:
    - name: nginx
      image: nginx:latest
      ports:
        - containerPort: 80
```

## 6. Deployment YAML Example

Create a file named `deployment.yaml`.

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: nginx-deployment
spec:
  replicas: 3
  selector:
    matchLabels:
      app: nginx
  template:
    metadata:
      labels:
        app: nginx
    spec:
      containers:
        - name: nginx
          image: nginx:latest
          ports:
            - containerPort: 80
```

## 7. Important Kubernetes Commands

```bash
# Create a Pod
kubectl apply -f pod.yaml

# Create a Deployment
kubectl apply -f deployment.yaml

# List Pods
kubectl get pods

# List Deployments
kubectl get deployments

# List ReplicaSets
kubectl get replicasets

# Describe a Pod
kubectl describe pod nginx-pod

# View Pod logs
kubectl logs nginx-pod

# Delete a Pod
kubectl delete pod nginx-pod

# Scale a Deployment to five replicas
kubectl scale deployment nginx-deployment --replicas=5

# Delete a Deployment
kubectl delete deployment nginx-deployment
```

## 8. What is Self-Healing?

Kubernetes uses controllers to maintain the desired state of workloads.

For example, if a Pod managed by a Deployment is deleted, Kubernetes creates a replacement to maintain the desired replica count.

## 9. Rolling Updates

A Deployment can update application versions gradually without replacing all Pods at once.

Example:

```bash
kubectl set image deployment/nginx-deployment nginx=nginx:1.27
```

## 10. Rollback

If a Deployment update causes problems, Kubernetes can roll back to a previous revision.

```bash
# Check rollout status
kubectl rollout status deployment/nginx-deployment

# View rollout history
kubectl rollout history deployment/nginx-deployment

# Roll back to the previous revision
kubectl rollout undo deployment/nginx-deployment
```

## 11. Pod vs Deployment

| Pod | Deployment |
|---|---|
| Runs containers | Manages Pods |
| Smallest deployable unit | Higher-level workload resource |
| Does not independently maintain replicas | Maintains desired replicas |
| Can be created directly | Creates and manages ReplicaSets |

## 12. Interview Questions

**Q1. What is a Pod?**

A Pod is the smallest deployable unit in Kubernetes.

**Q2. What is a Deployment?**

A Deployment manages Pods and provides scaling, updates, and rollback capabilities.

**Q3. What is a ReplicaSet?**

A ReplicaSet maintains a specified number of identical Pods.

**Q4. What happens if a Pod managed by a Deployment is deleted?**

The Deployment controller creates a replacement Pod to maintain the desired replica count.

**Q5. How do you scale a Deployment?**

Use `kubectl scale deployment DEPLOYMENT_NAME --replicas=NUMBER`.

**Q6. What is a rolling update?**

It gradually replaces old application Pods with new ones.

## 13. Practical Lab

Practical implementation will be covered later:

- Create an Nginx Pod.
- Create a Deployment with three replicas.
- Inspect Pods and ReplicaSets.
- Scale the Deployment.
- Delete a Pod and observe self-healing.
- Update the Nginx image.
- Perform a rollback.
