# Kubernetes Service Accounts

## 1. What is a Service Account?

A Service Account is a Kubernetes identity used by applications and processes running inside a Kubernetes cluster.

It allows Pods to authenticate with the Kubernetes API Server.

For example:
- An application Pod needs to read Kubernetes resources.
- A monitoring application needs access to cluster information.
- An automation process needs permission to perform specific Kubernetes operations.

Service Accounts provide identities for workloads, rather than human users.

## 2. Why Do We Use Service Accounts?

Service Accounts help applications communicate securely with the Kubernetes API.

Common use cases:

1. Allow Pods to access the Kubernetes API.
2. Provide identity to automation workloads.
3. Apply permissions using RBAC.
4. Avoid using administrator credentials inside application containers.
5. Control which Kubernetes resources an application can access.

## 3. Default Service Account

Every Kubernetes Namespace normally has a default Service Account.

Check Service Accounts:

```bash
kubectl get serviceaccounts
```

Short form:

```bash
kubectl get sa
```

Check the default Service Account:

```bash
kubectl describe serviceaccount default
```

## 4. Create a Service Account

Create a Service Account named `app-service-account`.

```bash
kubectl create serviceaccount app-service-account
```

Verify:

```bash
kubectl get serviceaccounts
```

Describe it:

```bash
kubectl describe serviceaccount app-service-account
```

## 5. Create a Service Account Using YAML

Create a file named `service-account.yaml`.

```yaml
apiVersion: v1
kind: ServiceAccount
metadata:
  name: app-service-account
  namespace: default
```

Apply the configuration:

```bash
kubectl apply -f service-account.yaml
```

## 6. Assign a Service Account to a Pod

Example Pod configuration:

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: app-pod
spec:
  serviceAccountName: app-service-account
  containers:
    - name: nginx
      image: nginx:latest
```

The Pod now uses the specified Service Account identity.

## 7. Service Account and RBAC

Creating a Service Account does not automatically give it permission to read or modify Kubernetes resources.

RBAC controls what the identity is allowed to do.

Important RBAC resources:

| Resource | Purpose |
|---|---|
| Role | Defines permissions within a Namespace |
| ClusterRole | Defines cluster-wide or reusable permissions |
| RoleBinding | Assigns a Role or ClusterRole to subjects in a Namespace |
| ClusterRoleBinding | Assigns a ClusterRole at cluster scope |

## 8. Create a Role

Example: Allow an application to read Pods in the default Namespace.

Create `role.yaml`:

```yaml
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  name: pod-reader
  namespace: default
rules:
  - apiGroups: [""]
    resources: ["pods"]
    verbs: ["get", "list", "watch"]
```

Apply:

```bash
kubectl apply -f role.yaml
```

## 9. Create a RoleBinding

Create `rolebinding.yaml`:

```yaml
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: app-pod-reader
  namespace: default
subjects:
  - kind: ServiceAccount
    name: app-service-account
    namespace: default
roleRef:
  kind: Role
  name: pod-reader
  apiGroup: rbac.authorization.k8s.io
```

Apply:

```bash
kubectl apply -f rolebinding.yaml
```

The Service Account can now read Pods in the default Namespace using the assigned permissions.

## 10. Verify Permissions

Check whether the Service Account can list Pods:

```bash
kubectl auth can-i list pods --as=system:serviceaccount:default:app-service-account -n default
```

Expected output:

```text
yes
```

Check whether it can delete Pods:

```bash
kubectl auth can-i delete pods --as=system:serviceaccount:default:app-service-account -n default
```

Expected output:

```text
no
```

The second command should return `no` because the Role does not grant delete permission.

## 11. Service Account Token

Kubernetes can provide Service Account credentials to Pods through projected volumes.

Important points:

- Modern Kubernetes commonly uses short-lived, rotating Service Account tokens.
- Token projection is generally managed automatically.
- Avoid creating long-lived tokens unless there is a specific requirement.
- Never expose Service Account tokens in public repositories.
- Disable automatic token mounting when a workload does not need API access.

Example:

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: secure-app
spec:
  automountServiceAccountToken: false
  containers:
    - name: nginx
      image: nginx:latest
```

## 12. Important Kubernetes Commands

List Service Accounts:

```bash
kubectl get sa
```

Create a Service Account:

```bash
kubectl create serviceaccount app-service-account
```

Describe a Service Account:

```bash
kubectl describe sa app-service-account
```

List Roles:

```bash
kubectl get roles
```

List RoleBindings:

```bash
kubectl get rolebindings
```

Check permissions:

```bash
kubectl auth can-i list pods --as=system:serviceaccount:default:app-service-account
```

Delete a Service Account:

```bash
kubectl delete serviceaccount app-service-account
```

## 13. Best Practices

1. Create separate Service Accounts for different applications.
2. Follow the principle of least privilege.
3. Use RBAC to grant only required permissions.
4. Avoid using the default Service Account for sensitive workloads.
5. Disable automatic token mounting when API access is unnecessary.
6. Never store tokens in GitHub repositories.
7. Prefer short-lived credentials.
8. Review Service Account permissions regularly.

## 14. Interview Questions

**Q1. What is a Kubernetes Service Account?**

It is an identity used by Pods and applications to authenticate with the Kubernetes API Server.

**Q2. What is the difference between a User Account and a Service Account?**

User identities are generally for people, while Service Accounts are intended for workloads and applications.

**Q3. Does creating a Service Account automatically grant permissions?**

No. Permissions must be assigned through RBAC or another applicable authorization mechanism.

**Q4. What is RoleBinding?**

RoleBinding grants the permissions defined in a Role or ClusterRole to a user, group, or Service Account within a Namespace.

**Q5. What does automountServiceAccountToken do?**

It controls whether Kubernetes automatically mounts Service Account credentials into a Pod.

**Q6. Why should we follow the principle of least privilege?**

It limits the impact of compromised applications by giving each workload only the permissions it needs.

## 15. Practical Lab (For Future Practice)

1. Create a Service Account.
2. Create a Role that can read Pods.
3. Create a RoleBinding.
4. Assign the Service Account to a Pod.
5. Test permissions using `kubectl auth can-i`.
6. Try accessing a resource without permission.
7. Disable automatic token mounting on a separate test Pod.

## Conclusion

Service Accounts provide identities for Kubernetes workloads. Combined with RBAC, they help secure applications and control access to Kubernetes resources.
