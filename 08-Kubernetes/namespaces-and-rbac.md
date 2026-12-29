# Kubernetes Namespaces and RBAC

## 1. What is a Kubernetes Namespace?

A Namespace is a logical way to divide Kubernetes cluster resources into separate groups.

Namespaces help organize resources and separate environments such as Development, Testing, and Production.

### Common Kubernetes Namespaces

- `default` – Default namespace for resources.
- `kube-system` – System components managed by Kubernetes.
- `kube-public` – Publicly readable cluster information.
- `kube-node-lease` – Node heartbeat and lease information.

## 2. Why Use Namespaces?

Namespaces help with:

- Resource organization.
- Environment separation.
- Access control.
- Resource quota management.
- Managing multiple applications in one cluster.

## 3. Namespace Commands

List all namespaces:

```bash
kubectl get namespaces
```

Create a namespace:

```bash
kubectl create namespace development
```

Create another namespace:

```bash
kubectl create namespace production
```

View resources in a namespace:

```bash
kubectl get pods -n development
```

Delete a namespace:

```bash
kubectl delete namespace development
```

Note: Deleting a namespace also deletes the resources inside it.

## 4. Create Namespace Using YAML

Create a file named `namespace.yaml`:

```yaml
apiVersion: v1
kind: Namespace
metadata:
  name: development
```

Apply the configuration:

```bash
kubectl apply -f namespace.yaml
```

Verify:

```bash
kubectl get namespaces
```

## 5. What is RBAC?

RBAC stands for Role-Based Access Control.

It controls what users, groups, and ServiceAccounts can do inside a Kubernetes cluster.

RBAC follows the principle of least privilege: give each identity only the permissions it needs.

## 6. Important RBAC Components

### Role

A Role defines permissions within a specific namespace.

### ClusterRole

A ClusterRole defines permissions at the cluster level or reusable permissions that can be bound within a namespace.

### RoleBinding

A RoleBinding grants a Role or ClusterRole's permissions within a particular namespace.

### ClusterRoleBinding

A ClusterRoleBinding grants ClusterRole permissions across the cluster.

## 7. RBAC Relationship

The basic relationship is:

- Role or ClusterRole defines permissions.
- RoleBinding or ClusterRoleBinding assigns those permissions to a subject.
- A subject can be a User, Group, or ServiceAccount.

## 8. Create a ServiceAccount

Create a file named `service-account.yaml`:

```yaml
apiVersion: v1
kind: ServiceAccount
metadata:
  name: developer-account
  namespace: development
```

Apply:

```bash
kubectl apply -f service-account.yaml
```

Verify:

```bash
kubectl get serviceaccounts -n development
```

## 9. Create a Role

The following Role allows reading Pods in the development namespace.

Create `role.yaml`:

```yaml
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  name: pod-reader
  namespace: development
rules:
  - apiGroups: [""]
    resources: ["pods"]
    verbs: ["get", "list", "watch"]
```

Apply:

```bash
kubectl apply -f role.yaml
```

## 10. Create a RoleBinding

This RoleBinding assigns the `pod-reader` Role to the `developer-account` ServiceAccount.

Create `role-binding.yaml`:

```yaml
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: pod-reader-binding
  namespace: development
subjects:
  - kind: ServiceAccount
    name: developer-account
    namespace: development
roleRef:
  kind: Role
  name: pod-reader
  apiGroup: rbac.authorization.k8s.io
```

Apply:

```bash
kubectl apply -f role-binding.yaml
```

## 11. Verify RBAC Permissions

Check whether the ServiceAccount can list Pods:

```bash
kubectl auth can-i list pods \
  --namespace development \
  --as=system:serviceaccount:development:developer-account
```

Expected output:

```text
yes
```

Check whether it can delete Pods:

```bash
kubectl auth can-i delete pods \
  --namespace development \
  --as=system:serviceaccount:development:developer-account
```

Expected output:

```text
no
```

The Role does not grant delete permission.

## 12. Useful Kubernetes RBAC Commands

List Roles:

```bash
kubectl get roles -n development
```

List RoleBindings:

```bash
kubectl get rolebindings -n development
```

List ClusterRoles:

```bash
kubectl get clusterroles
```

List ClusterRoleBindings:

```bash
kubectl get clusterrolebindings
```

Describe a Role:

```bash
kubectl describe role pod-reader -n development
```

Describe a RoleBinding:

```bash
kubectl describe rolebinding pod-reader-binding -n development
```

## 13. RBAC Best Practices

- Follow the principle of least privilege.
- Avoid giving unnecessary cluster-admin permissions.
- Use namespaces to separate environments.
- Prefer ServiceAccounts for application access.
- Review RoleBindings regularly.
- Avoid sharing long-lived credentials.
- Give only the required API permissions.

## 14. Common Interview Questions

**Q1. What is a Kubernetes Namespace?**

A Namespace logically separates resources within a Kubernetes cluster.

**Q2. What is RBAC?**

RBAC controls access to Kubernetes resources based on assigned roles and permissions.

**Q3. What is the difference between Role and ClusterRole?**

A Role applies within a namespace, while a ClusterRole defines permissions at the cluster level or reusable permissions.

**Q4. What is the difference between RoleBinding and ClusterRoleBinding?**

RoleBinding grants permissions within a namespace. ClusterRoleBinding grants permissions across the cluster.

**Q5. What is a ServiceAccount?**

A ServiceAccount provides an identity for processes running inside Pods to interact with the Kubernetes API.

**Q6. What is the principle of least privilege?**

It means granting only the minimum permissions required to perform a task.

## 15. Practical Lab

1. Create a namespace named `development`.
2. Create a ServiceAccount named `developer-account`.
3. Create a Role that allows reading Pods.
4. Create a RoleBinding for the ServiceAccount.
5. Verify permissions using `kubectl auth can-i`.
6. Confirm that the ServiceAccount cannot delete Pods.

## Conclusion

Namespaces organize Kubernetes resources, while RBAC controls access to those resources.

Both are important for building secure, organized, and production-ready Kubernetes environments.
