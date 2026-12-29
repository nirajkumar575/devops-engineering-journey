# Kubernetes Deployment Strategies

## 1. What are Deployment Strategies?

Deployment Strategies define how new application versions are released and how existing versions are replaced.

They help DevOps Engineers reduce downtime, control release risk, and maintain application availability.

Common deployment strategies:

1. Recreate Deployment
2. Rolling Update
3. Blue-Green Deployment
4. Canary Deployment

## 2. Recreate Deployment

In the Recreate strategy, Kubernetes terminates all existing Pods before creating new Pods.

Example:

```text
Old Version: v1
    |
    v
Stop All Old Pods
    |
    v
Create New Pods
    |
    v
New Version: v2
```

Advantages:
- Simple to configure.
- Prevents old and new versions from running simultaneously.

Disadvantages:
- Causes downtime during replacement.
- Not suitable for applications requiring continuous availability.

Example YAML:

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: myapp
spec:
  replicas: 3
  strategy:
    type: Recreate
  selector:
    matchLabels:
      app: myapp
  template:
    metadata:
      labels:
        app: myapp
    spec:
      containers:
        - name: myapp
          image: nginx:1.27
```

## 3. Rolling Update

A Rolling Update gradually replaces old Pods with new Pods.

Example:

```text
Old Pods: v1 v1 v1

Update Begins:
New Pods: v2 v1 v1

Update Continues:
New Pods: v2 v2 v1

Update Complete:
New Pods: v2 v2 v2
```

Advantages:
- Reduces downtime.
- Built into Kubernetes Deployments.
- Allows gradual replacement.

Disadvantages:
- Old and new versions may run simultaneously.
- Applications must support compatibility between versions.

Example YAML:

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: myapp
spec:
  replicas: 3
  strategy:
    type: RollingUpdate
    rollingUpdate:
      maxSurge: 1
      maxUnavailable: 0
  selector:
    matchLabels:
      app: myapp
  template:
    metadata:
      labels:
        app: myapp
    spec:
      containers:
        - name: myapp
          image: nginx:1.27
```

## 4. Blue-Green Deployment

Blue-Green Deployment maintains two separate application environments.

- Blue: Current production version.
- Green: New application version.

The new version is deployed and tested in the Green environment before traffic is switched to it.

Example:

```text
             Users
               |
               v
          Kubernetes Service
               |
          Blue Environment
             (v1)

New Version:
          Green Environment
             (v2)

After Testing:
          Switch Service
               |
               v
          Green Environment
             (v2)
```

Advantages:
- Fast traffic switching.
- Easier application rollback by switching traffic back.
- New version can be tested before release.

Disadvantages:
- Requires additional resources.
- Database compatibility must be planned.
- Switching traffic does not automatically guarantee that the new version is healthy.

Kubernetes Services can be used to switch traffic by changing their Pod selectors.

## 5. Canary Deployment

Canary Deployment releases a new version to a small portion of users before gradually increasing traffic.

Example:

```text
Initial Release:
90% Traffic → v1
10% Traffic → v2

After Successful Testing:
50% Traffic → v1
50% Traffic → v2

Final Release:
100% Traffic → v2
```

Advantages:
- Reduces release risk.
- Allows testing with real production traffic.
- Helps identify problems early.

Disadvantages:
- Requires traffic management.
- Monitoring and analysis are important.
- More complex than a basic Rolling Update.

Important: Kubernetes Deployments alone do not provide percentage-based traffic splitting. A service mesh, ingress controller, gateway, or another traffic-management solution may be required.

## 6. Comparison of Deployment Strategies

| Strategy | Downtime | Complexity | Main Use |
|---|---|---|---|
| Recreate | Usually yes | Low | Simple applications |
| Rolling Update | Usually avoids downtime | Low | Standard application updates |
| Blue-Green | Can avoid downtime | Medium | Controlled version switching |
| Canary | Can avoid downtime | High | Gradual production releases |

Actual availability depends on application health, traffic routing, capacity, and configuration.

## 7. Kubernetes Commands

Check Deployments:

```bash
kubectl get deployments
```

Update application image:

```bash
kubectl set image deployment/myapp myapp=nginx:1.27
```

Check rollout:

```bash
kubectl rollout status deployment/myapp
```

View rollout history:

```bash
kubectl rollout history deployment/myapp
```

Undo the latest rollout:

```bash
kubectl rollout undo deployment/myapp
```

Check Services:

```bash
kubectl get services
```

## 8. Deployment Strategies in CI/CD

A typical deployment pipeline:

```text
Developer Pushes Code
        |
        v
CI Pipeline
        |
        v
Build Application
        |
        v
Run Automated Tests
        |
        v
Build Docker Image
        |
        v
Push Image to Registry
        |
        v
Deploy to Kubernetes
        |
        v
Monitor Application
        |
        v
Successful Release
```

The deployment pipeline can implement Rolling, Blue-Green, or Canary releases depending on the infrastructure and release requirements.

## 9. Best Practices

1. Use Rolling Updates for standard application deployments.
2. Configure readiness and liveness probes.
3. Use immutable and meaningful image tags.
4. Monitor application health during releases.
5. Test rollback procedures.
6. Use Canary releases for high-risk production changes.
7. Plan database migrations carefully.
8. Monitor logs, metrics, and error rates.
9. Avoid sending production traffic to an unverified version.

## 10. Interview Questions

**Q1. What is a Deployment Strategy?**

It defines how a new application version is released and how the old version is replaced.

**Q2. What is Blue-Green Deployment?**

It uses two separate environments. The new version is tested in one environment before production traffic is switched to it.

**Q3. What is Canary Deployment?**

It releases a new version to a small percentage of production traffic before gradually increasing exposure.

**Q4. What is the difference between Rolling Update and Recreate?**

Rolling Update gradually replaces Pods, while Recreate terminates old Pods before creating new ones.

**Q5. Does Kubernetes Deployment support Canary traffic splitting natively?**

No. Additional traffic-management infrastructure is generally needed for percentage-based traffic splitting.

**Q6. Which strategy is useful for testing a new version with real users?**

Canary Deployment.

## 11. Practical Lab (For Future Practice)

1. Create a Kubernetes Deployment.
2. Configure a Rolling Update.
3. Test a Recreate strategy.
4. Create Blue and Green Deployments.
5. Switch Service selectors between versions.
6. Study Canary traffic splitting using an appropriate traffic-management tool.
7. Monitor application health during each release.

## Conclusion

Deployment Strategies help DevOps Engineers release application updates safely. Understanding Rolling, Recreate, Blue-Green, and Canary deployments is important for managing production Kubernetes environments.
