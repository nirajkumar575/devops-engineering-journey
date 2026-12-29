# Kubernetes Rolling Updates and Rollbacks

## 1. What is a Rolling Update?

A Rolling Update is a deployment strategy in Kubernetes that gradually replaces old application Pods with new Pods.

It helps update an application without stopping all running instances at once.

Example:

An application is running with three replicas using `nginx:1.25`.

We want to update it to `nginx:1.27`.

Kubernetes gradually replaces the old Pods with new Pods.

## 2. How Rolling Updates Work

```text
Before Update:
Pod 1 → nginx:1.25
Pod 2 → nginx:1.25
Pod 3 → nginx:1.25

During Update:
Pod 1 → nginx:1.27
Pod 2 → nginx:1.25
Pod 3 → nginx:1.25

After Update:
Pod 1 → nginx:1.27
Pod 2 → nginx:1.27
Pod 3 → nginx:1.27
```

The exact replacement sequence depends on the Deployment strategy and its configuration.

## 3. Create a Deployment

Example:

```bash
kubectl create deployment nginx-app --image=nginx:1.25
```

Scale to three replicas:

```bash
kubectl scale deployment nginx-app --replicas=3
```

Check Pods:

```bash
kubectl get pods
```

## 4. Update the Application Image

Update the container image:

```bash
kubectl set image deployment/nginx-app nginx=nginx:1.27
```

This starts a Rolling Update.

Check rollout status:

```bash
kubectl rollout status deployment/nginx-app
```

View rollout history:

```bash
kubectl rollout history deployment/nginx-app
```

## 5. What is a Rollback?

A Rollback means returning an application Deployment to a previous revision.

It is useful when:

- A new release contains bugs.
- The application fails after deployment.
- A new configuration causes problems.
- The updated version does not work as expected.

## 6. Perform a Rollback

Check deployment history:

```bash
kubectl rollout history deployment/nginx-app
```

Undo the latest rollout:

```bash
kubectl rollout undo deployment/nginx-app
```

Check rollout status:

```bash
kubectl rollout status deployment/nginx-app
```

Check the current image:

```bash
kubectl get deployment nginx-app -o wide
```

## 7. Roll Back to a Specific Revision

First, check available revisions:

```bash
kubectl rollout history deployment/nginx-app
```

Roll back to a particular revision:

```bash
kubectl rollout undo deployment/nginx-app --to-revision=1
```

Replace `1` with the revision you want to restore.

## 8. Deployment Strategy Configuration

Kubernetes Deployments support two main strategies:

### RollingUpdate

Gradually replaces old Pods with new Pods.

### Recreate

Terminates existing Pods before creating new Pods.

Example YAML:

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: nginx-app
spec:
  replicas: 3
  strategy:
    type: RollingUpdate
    rollingUpdate:
      maxSurge: 1
      maxUnavailable: 1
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
          image: nginx:1.27
          ports:
            - containerPort: 80
```

## 9. Important Rolling Update Parameters

| Parameter | Meaning |
|---|---|
| maxSurge | Maximum number of extra Pods allowed during an update |
| maxUnavailable | Maximum number of unavailable Pods allowed during an update |

For example:

With three desired replicas, `maxSurge: 1` allows Kubernetes to create one additional Pod during the update.

`maxUnavailable: 1` allows one desired Pod to be unavailable during the update.

## 10. Important Kubernetes Commands

Update image:

```bash
kubectl set image deployment/nginx-app nginx=nginx:1.27
```

Check rollout:

```bash
kubectl rollout status deployment/nginx-app
```

View rollout history:

```bash
kubectl rollout history deployment/nginx-app
```

Undo rollout:

```bash
kubectl rollout undo deployment/nginx-app
```

Undo to a specific revision:

```bash
kubectl rollout undo deployment/nginx-app --to-revision=1
```

Pause rollout:

```bash
kubectl rollout pause deployment/nginx-app
```

Resume rollout:

```bash
kubectl rollout resume deployment/nginx-app
```

Restart Deployment:

```bash
kubectl rollout restart deployment/nginx-app
```

## 11. Rolling Updates in CI/CD

A typical DevOps pipeline looks like this:

```text
Developer Pushes Code
        |
        v
CI Pipeline Starts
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
Update Kubernetes Deployment
        |
        v
Check Rollout Status
        |
        v
Application Running
```

If a release fails, the team can investigate and roll back to a previous Deployment revision.

## 12. Best Practices

1. Use readiness probes to verify application availability.
2. Configure appropriate maxSurge and maxUnavailable values.
3. Use meaningful image tags instead of relying on `latest`.
4. Monitor rollout status.
5. Keep previous application versions available.
6. Test rollback procedures before production releases.
7. Use automated tests before deployment.
8. Remember that Deployment rollback does not automatically reverse database schema changes or external side effects.

## 13. Interview Questions

**Q1. What is a Rolling Update in Kubernetes?**

It gradually replaces old application Pods with new Pods during a Deployment update.

**Q2. What is a Rollback?**

A rollback restores a Deployment to a previous revision.

**Q3. What is maxSurge?**

It defines the maximum number of extra Pods that can be created during a Rolling Update.

**Q4. What is maxUnavailable?**

It defines the maximum number of desired Pods that can be unavailable during a Rolling Update.

**Q5. How do you check rollout status?**

Use `kubectl rollout status deployment/DEPLOYMENT_NAME`.

**Q6. How do you undo a Deployment update?**

Use `kubectl rollout undo deployment/DEPLOYMENT_NAME`.

**Q7. Does a Kubernetes rollback reverse database changes?**

No. It restores the Deployment revision, not database schema changes or external data modifications.

## 14. Practical Lab (For Future Practice)

1. Create an Nginx Deployment with three replicas.
2. Update the image version.
3. Observe the Rolling Update.
4. Check rollout history.
5. Perform a rollback.
6. Verify the restored image version.
7. Practice pausing and resuming a rollout.

## Conclusion

Rolling Updates and Rollbacks are essential Kubernetes deployment capabilities. They help DevOps Engineers release new application versions gradually and recover from unsuccessful deployments.
