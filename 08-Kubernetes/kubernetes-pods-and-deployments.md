# Kubernetes Pods and Deployments

## 1. Introduction

Pods and Deployments are fundamental Kubernetes resources used to run and manage containerized applications.

- A Pod is the smallest deployable unit in Kubernetes.
- A Deployment manages application Pods and maintains the desired number of replicas.
- A ReplicaSet ensures that the required number of Pod replicas are running.

## 2. What is a Pod?

A Pod is the smallest deployable unit in Kubernetes.

It represents one or more containers that share:

- Network namespace.
- Pod IP address.
- Storage volumes.
- A common lifecycle.

Most Pods contain one application container, but a Pod can contain multiple closely related containers.

### Example

A Pod may contain:

- Main application container.
- Logging sidecar container.

Containers inside the same Pod can communicate using `localhost`.

## 3. Single-Container Pod

A Single-Container Pod contains one application container.

Example YAML:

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
      image: nginx:stable
      ports:
        - containerPort: 80
```

Save the file as:

`nginx-pod.yaml`

Create the Pod:

```bash
kubectl apply -f nginx-pod.yaml
```

Check the Pod:

```bash
kubectl get pods
```

View detailed information:

```bash
kubectl describe pod nginx-pod
```

Delete the Pod:

```bash
kubectl delete -f nginx-pod.yaml
```

## 4. Multi-Container Pod

A Multi-Container Pod contains two or more containers that work together.

Common patterns include:

- Sidecar Pattern.
- Ambassador Pattern.
- Adapter Pattern.

### Sidecar Pattern

A sidecar container provides supporting functionality to the main application.

Example:

- Main container runs the application.
- Sidecar container collects or forwards logs.

Example YAML:

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: multi-container-pod
spec:
  containers:
    - name: application
      image: nginx:stable

    - name: sidecar
      image: busybox:1.36
      command:
        - sh
        - -c
        - "while true; do sleep 30; done"
```

Create the Pod:

```bash
kubectl apply -f multi-container-pod.yaml
```

Check containers:

```bash
kubectl get pod multi-container-pod
```

View logs of a specific container:

```bash
kubectl logs multi-container-pod -c application
```

## 5. Important Pod Lifecycle Phases

Kubernetes Pods have different lifecycle phases.

| Phase | Description |
|---|---|
| Pending | Pod has been accepted but is not fully running yet |
| Running | Pod is assigned to a Node and at least one container is running or starting |
| Succeeded | All containers completed successfully |
| Failed | All containers have terminated and at least one failed |
| Unknown | Pod status cannot be determined |

Check Pod status:

```bash
kubectl get pods
```

## 6. What is a ReplicaSet?

A ReplicaSet ensures that a specified number of identical Pod replicas are running.

Example:

If the desired replica count is 3, ReplicaSet works to maintain 3 matching Pods.

If one Pod is deleted or fails, ReplicaSet attempts to create another Pod.

Example YAML:

```yaml
apiVersion: apps/v1
kind: ReplicaSet
metadata:
  name: nginx-replicaset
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
          image: nginx:stable
          ports:
            - containerPort: 80
```

Create ReplicaSet:

```bash
kubectl apply -f nginx-replicaset.yaml
```

Check ReplicaSet:

```bash
kubectl get replicasets
```

Check Pods:

```bash
kubectl get pods
```

Delete ReplicaSet:

```bash
kubectl delete -f nginx-replicaset.yaml
```

## 7. What is a Deployment?

A Deployment is a Kubernetes resource that manages application updates and ReplicaSets.

It provides:

- Desired replica management.
- Rolling updates.
- Rollbacks.
- Declarative application updates.
- Pod replacement through ReplicaSets.

Deployments are generally preferred over manually creating standalone Pods for stateless applications.

## 8. Deployment YAML Configuration

Example:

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
          image: nginx:stable
          ports:
            - containerPort: 80
```

Save as:

`nginx-deployment.yaml`

Apply the Deployment:

```bash
kubectl apply -f nginx-deployment.yaml
```

Check Deployment:

```bash
kubectl get deployments
```

Check ReplicaSet:

```bash
kubectl get replicasets
```

Check Pods:

```bash
kubectl get pods
```

## 9. Scaling a Deployment

Scaling means increasing or decreasing the number of application replicas.

Example:

Scale to 5 replicas:

```bash
kubectl scale deployment nginx-deployment --replicas=5
```

Verify:

```bash
kubectl get deployments
kubectl get pods
```

Scale down to 2 replicas:

```bash
kubectl scale deployment nginx-deployment --replicas=2
```

Scaling can also be defined by updating the `replicas` field in YAML and applying the configuration.

## 10. Rolling Updates

A Rolling Update gradually replaces old Pods with new Pods.

It helps deploy application updates without intentionally stopping all replicas at once.

Example:

Update the container image:

```bash
kubectl set image deployment/nginx-deployment nginx=nginx:1.27
```

Check rollout status:

```bash
kubectl rollout status deployment/nginx-deployment
```

View rollout history:

```bash
kubectl rollout history deployment/nginx-deployment
```

Important Deployment settings:

- `maxSurge`: Maximum number of additional Pods allowed during an update.
- `maxUnavailable`: Maximum number of Pods that can be unavailable during an update.

These settings control the Rolling Update behavior.

## 11. Rollback a Deployment

Rollback restores a previous Deployment revision.

Example:

```bash
kubectl rollout undo deployment/nginx-deployment
```

Check status:

```bash
kubectl rollout status deployment/nginx-deployment
```

View revision history:

```bash
kubectl rollout history deployment/nginx-deployment
```

Rollback to a specific revision:

```bash
kubectl rollout undo deployment/nginx-deployment --to-revision=2
```

## 12. Restart a Deployment

To trigger a rolling restart:

```bash
kubectl rollout restart deployment/nginx-deployment
```

Check restart status:

```bash
kubectl rollout status deployment/nginx-deployment
```

A restart recreates Pods. It does not fix the underlying cause of an application failure.

## 13. Deployment Strategies

### Recreate Strategy

The Recreate strategy terminates existing Pods before creating new Pods.

Example:

```yaml
spec:
  strategy:
    type: Recreate
```

This strategy may cause downtime.

### RollingUpdate Strategy

The RollingUpdate strategy gradually replaces existing Pods.

Example:

```yaml
spec:
  strategy:
    type: RollingUpdate
    rollingUpdate:
      maxSurge: 1
      maxUnavailable: 1
```

This is the default Deployment strategy.

## 14. Pod Resource Requests and Limits

Resource requests and limits define CPU and memory requirements.

Example:

```yaml
resources:
  requests:
    cpu: "100m"
    memory: "128Mi"
  limits:
    cpu: "500m"
    memory: "512Mi"
```

- Requests help the Scheduler select a suitable Node.
- Limits restrict the resources a container can consume.
- CPU can be throttled when its limit is reached.
- A container exceeding its memory limit may be terminated with an OOMKilled reason.

## 15. Pod Health Checks

Kubernetes supports three important probes.

### Liveness Probe

Checks whether a container should be restarted.

### Readiness Probe

Checks whether a container is ready to receive traffic.

### Startup Probe

Allows slow-starting applications additional time to initialize before other probes take effect.

Example:

```yaml
livenessProbe:
  httpGet:
    path: /
    port: 80
  initialDelaySeconds: 10
  periodSeconds: 10

readinessProbe:
  httpGet:
    path: /
    port: 80
  initialDelaySeconds: 5
  periodSeconds: 5
```

## 16. Troubleshooting Pods and Deployments

Common problems:

| Problem | Possible Reason |
|---|---|
| Pending | Insufficient resources or scheduling constraints |
| ImagePullBackOff | Invalid image or registry access issue |
| CrashLoopBackOff | Application repeatedly crashes |
| ErrImagePull | Image cannot be downloaded |
| OOMKilled | Container exceeded memory limit |
| CreateContainerConfigError | Invalid configuration or missing dependency |
| Deployment unavailable | Pods are not becoming Ready |

Useful commands:

```bash
kubectl get pods
kubectl describe pod <pod-name>
kubectl logs <pod-name>
kubectl logs <pod-name> --previous
kubectl get deployments
kubectl describe deployment <deployment-name>
kubectl get events --sort-by=.metadata.creationTimestamp
```

## 17. Practical Deployment Workflow

Create a Deployment:

```bash
kubectl create deployment nginx --image=nginx:stable
```

Scale it:

```bash
kubectl scale deployment nginx --replicas=3
```

Check Pods:

```bash
kubectl get pods
```

Check Deployment:

```bash
kubectl get deployments
```

Update the image:

```bash
kubectl set image deployment/nginx nginx=nginx:1.27
```

Monitor rollout:

```bash
kubectl rollout status deployment/nginx
```

Rollback:

```bash
kubectl rollout undo deployment/nginx
```

Delete Deployment:

```bash
kubectl delete deployment nginx
```

## 18. Best Practices

- Prefer Deployments over standalone Pods for stateless workloads.
- Use meaningful labels and selectors.
- Define CPU and memory requests and limits.
- Configure appropriate health probes.
- Use specific, controlled image versions.
- Avoid using the `latest` image tag in production.
- Use rolling updates for controlled deployments.
- Test rollback procedures.
- Monitor application logs and events.
- Store sensitive configuration in Kubernetes Secrets or an appropriate external secret manager.
- Use multiple replicas when availability requirements justify them.

## 19. Interview Questions

**Q1. What is a Pod?**

A Pod is the smallest deployable unit in Kubernetes and can contain one or more containers.

**Q2. Can a Pod contain multiple containers?**

Yes. Multiple containers can run in the same Pod and share network and storage resources.

**Q3. What is a ReplicaSet?**

A ReplicaSet maintains the desired number of matching Pod replicas.

**Q4. What is a Deployment?**

A Deployment manages ReplicaSets and provides declarative updates, scaling, and rollback capabilities.

**Q5. What happens if a Pod crashes?**

A controller such as ReplicaSet attempts to maintain the desired number of Pods. Container restart behavior also depends on the Pod restart policy.

**Q6. What is Rolling Update?**

Rolling Update gradually replaces old application Pods with new Pods.

**Q7. What is Rollback?**

Rollback restores a previous Deployment revision.

**Q8. What is the difference between a Pod and a Deployment?**

A Pod runs containers, while a Deployment manages application Pods and their desired replicas.

**Q9. What is the purpose of resource requests?**

Requests specify the resources required by a container and help the Scheduler place Pods on suitable Nodes.

**Q10. What is the purpose of a Readiness Probe?**

It determines whether a container is ready to receive application traffic.

## 20. Key Takeaways

- Pods are the smallest deployable Kubernetes units.
- A Pod can contain one or more containers.
- ReplicaSets maintain the desired number of Pod replicas.
- Deployments manage ReplicaSets and application updates.
- Scaling changes the desired number of replicas.
- Rolling Updates gradually replace application Pods.
- Rollbacks restore previous Deployment revisions.
- Resource requests and limits help manage CPU and memory.
- Health probes help Kubernetes monitor application health.
