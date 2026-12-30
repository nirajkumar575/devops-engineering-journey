# Kubernetes Namespaces and RBAC

## 1. Introduction

Kubernetes provides Namespaces and Role-Based Access Control (RBAC) to organize cluster resources and control access.

These features help DevOps engineers manage multiple teams, applications, and environments securely.

Important concepts:

- Namespaces
- ServiceAccounts
- Roles
- RoleBindings
- ClusterRoles
- ClusterRoleBindings
- RBAC

## 2. What is a Kubernetes Namespace?

A Namespace is a logical isolation mechanism used to organize Kubernetes resources within a cluster.

Namespaces help separate applications, teams, and environments.

Examples:

- development
- testing
- staging
- production
- monitoring

A single Kubernetes cluster can contain multiple Namespaces.

### Benefits of Namespaces

1. Organize cluster resources.
2. Separate development and production workloads.
3. Apply resource quotas.
4. Configure access permissions.
5. Reduce naming conflicts between teams.

## 3. Default Kubernetes Namespaces

Kubernetes creates several default Namespaces.

Check them:

```bash
kubectl get namespaces
```

Common Namespaces:

| Namespace | Purpose |
|---|---|
| default | Default location for resources when no Namespace is specified |
| kube-system | Kubernetes system components |
| kube-public | Publicly readable resources, subject to permissions |
| kube-node-lease | Node lease objects used for node heartbeats |

## 4. Creating a Namespace

Create a Namespace:

```bash
kubectl create namespace development
```

Verify:

```bash
kubectl get namespaces
```

Create another Namespace:

```bash
kubectl create namespace production
```

List all Namespaces:

```bash
kubectl get ns
```

## 5. Creating a Namespace Using YAML

Example:

```yaml
apiVersion: v1
kind: Namespace
metadata:
  name: testing
```

Apply:

```bash
kubectl apply -f namespace.yaml
```

Verify:

```bash
kubectl get namespace testing
```

## 6. Deploying Applications in Namespaces

Create a Deployment inside the development Namespace:

```bash
kubectl create deployment nginx --image=nginx -n development
```

Verify:

```bash
kubectl get deployments -n development
```

Check Pods:

```bash
kubectl get pods -n development
```

List Pods from all Namespaces:

```bash
kubectl get pods -A
```

You can also specify the Namespace in YAML:

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: web-app
  namespace: development
spec:
  replicas: 2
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
          image: nginx
```

## 7. What is RBAC?

RBAC stands for Role-Based Access Control.

It is a Kubernetes authorization mechanism that controls what users, groups, and ServiceAccounts can do with cluster resources.

RBAC answers two important questions:

- Who can access Kubernetes resources?
- What actions can they perform?

Examples:

- Developer can view Pods.
- DevOps engineer can manage Deployments.
- Administrator can manage cluster-level resources.

RBAC uses four main resources:

1. Role
2. RoleBinding
3. ClusterRole
4. ClusterRoleBinding

## 8. What is a Role?

A Role defines permissions within a specific Namespace.

It specifies:

- API groups
- Resources
- Allowed verbs or actions

Common Kubernetes verbs:

| Verb | Meaning |
|---|---|
| get | Read a specific resource |
| list | List resources |
| watch | Watch resource changes |
| create | Create resources |
| update | Update resources |
| patch | Apply partial updates |
| delete | Delete resources |

### Example Role

This Role allows reading Pods in the development Namespace.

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

Verify:

```bash
kubectl get roles -n development
```

## 9. What is a RoleBinding?

A RoleBinding connects a Role to a user, group, or ServiceAccount.

It grants the permissions defined by that Role within the RoleBinding's Namespace.

### Example RoleBinding

```yaml
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: pod-reader-binding
  namespace: development
subjects:
  - kind: ServiceAccount
    name: developer-sa
    namespace: development
roleRef:
  apiGroup: rbac.authorization.k8s.io
  kind: Role
  name: pod-reader
```

Apply:

```bash
kubectl apply -f rolebinding.yaml
```

Verify:

```bash
kubectl get rolebindings -n development
```

The ServiceAccount must exist in the specified Namespace.

## 10. What is a ServiceAccount?

A ServiceAccount provides an identity for processes running inside Pods.

Applications use ServiceAccounts when they need to interact with the Kubernetes API.

Examples:

- Monitoring applications
- Deployment automation
- Kubernetes controllers
- Custom applications using the Kubernetes API

Create a ServiceAccount:

```bash
kubectl create serviceaccount developer-sa -n development
```

Verify:

```bash
kubectl get serviceaccounts -n development
```

Describe:

```bash
kubectl describe serviceaccount developer-sa -n development
```

Modern Kubernetes versions generally use short-lived, automatically projected ServiceAccount tokens for Pods when needed. Avoid manually creating long-lived token Secrets unless there is a specific requirement.

## 11. What is a ClusterRole?

A ClusterRole defines permissions that can apply at the cluster level.

Unlike a Role, it is not restricted to one Namespace.

ClusterRoles can define permissions for:

- Cluster-scoped resources
- Namespaced resources across Namespaces when used with ClusterRoleBinding
- Reusable permission definitions

### Example ClusterRole

This ClusterRole allows reading Nodes and Pods.

```yaml
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRole
metadata:
  name: cluster-reader
rules:
  - apiGroups: [""]
    resources: ["nodes", "pods"]
    verbs: ["get", "list", "watch"]
```

Apply:

```bash
kubectl apply -f clusterrole.yaml
```

Verify:

```bash
kubectl get clusterroles
```

## 12. What is a ClusterRoleBinding?

A ClusterRoleBinding grants the permissions defined in a ClusterRole across the cluster.

### Example ClusterRoleBinding

```yaml
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRoleBinding
metadata:
  name: cluster-reader-binding
subjects:
  - kind: ServiceAccount
    name: developer-sa
    namespace: development
roleRef:
  apiGroup: rbac.authorization.k8s.io
  kind: ClusterRole
  name: cluster-reader
```

Apply:

```bash
kubectl apply -f clusterrolebinding.yaml
```

Verify:

```bash
kubectl get clusterrolebindings
```

Important: This example grants cluster-wide read access to Pods and Nodes. Do not use ClusterRoleBinding when only Namespace-level access is required.

## 13. Role vs ClusterRole

| Feature | Role | ClusterRole |
|---|---|---|
| Scope | Namespace | Cluster |
| Resource | Namespaced resources | Namespaced and cluster-scoped resources |
| Reusability | Namespace-specific | Can be reused across Namespaces |
| Binding | RoleBinding | RoleBinding or ClusterRoleBinding |

A ClusterRole can also be referenced by a RoleBinding to grant its permissions only within that RoleBinding's Namespace.

## 14. RoleBinding vs ClusterRoleBinding

| Feature | RoleBinding | ClusterRoleBinding |
|---|---|---|
| Purpose | Grants permissions within one Namespace | Grants permissions cluster-wide |
| References | Role or ClusterRole | ClusterRole |
| Scope | Namespace | Cluster |

## 15. Checking RBAC Permissions

Check whether the current identity can perform an action:

```bash
kubectl auth can-i get pods -n development
```

Check Deployment permissions:

```bash
kubectl auth can-i create deployments -n development
```

Check cluster-wide Node permissions:

```bash
kubectl auth can-i get nodes
```

Check permissions for a ServiceAccount:

```bash
kubectl auth can-i get pods \
  --as=system:serviceaccount:development:developer-sa \
  -n development
```

The impersonating identity must have permission to impersonate the specified ServiceAccount.

## 16. Important RBAC Commands

List Roles:

```bash
kubectl get roles -A
```

List RoleBindings:

```bash
kubectl get rolebindings -A
```

List ClusterRoles:

```bash
kubectl get clusterroles
```

List ClusterRoleBindings:

```bash
kubectl get clusterrolebindings
```

List ServiceAccounts:

```bash
kubectl get serviceaccounts -A
```

Describe a Role:

```bash
kubectl describe role pod-reader -n development
```

Check current context:

```bash
kubectl config current-context
```

## 17. Namespace Resource Isolation

Namespaces organize resources, but they do not automatically provide complete security isolation.

For better isolation, combine Namespaces with:

- RBAC
- ResourceQuota
- LimitRange
- NetworkPolicy
- Pod Security Standards
- Admission controls

Example:

A company can create separate Namespaces for development and production and assign different permissions to each team.

## 18. RBAC Security Best Practices

1. Follow the principle of least privilege.
2. Avoid granting cluster-admin permissions unnecessarily.
3. Use ServiceAccounts for applications.
4. Give developers only the permissions they need.
5. Prefer RoleBindings for Namespace-specific access.
6. Avoid sharing ServiceAccount tokens.
7. Review permissions regularly.
8. Use short-lived credentials where possible.
9. Audit access to sensitive Kubernetes resources.
10. Restrict access to Secrets carefully.

## 19. DevOps Real-World Scenario

Suppose a company has three teams:

- Development team
- Testing team
- Production operations team

A suitable design:

**Development Namespace**
- Developers can view and manage development workloads.
- Developers cannot access production resources.

**Testing Namespace**
- Test engineers can inspect Pods and Deployments.
- Testing workloads remain separate from production.

**Production Namespace**
- Only authorized DevOps engineers can manage production workloads.
- Sensitive Secrets are accessible only to authorized identities.

RBAC, Namespaces, ResourceQuota, and NetworkPolicy can work together to support this separation.

## 20. Interview Questions

**Q1. What is a Kubernetes Namespace?**

A Namespace logically organizes and separates resources within a cluster.

**Q2. What is RBAC?**

RBAC is an authorization mechanism that controls what users, groups, and ServiceAccounts can do.

**Q3. What is a Role?**

A Role defines permissions within a Namespace.

**Q4. What is a RoleBinding?**

A RoleBinding assigns a Role or ClusterRole's permissions to a subject within a Namespace.

**Q5. What is a ClusterRole?**

A ClusterRole defines permissions that can apply across Namespaces or to cluster-scoped resources.

**Q6. What is a ClusterRoleBinding?**

It grants ClusterRole permissions at the cluster level.

**Q7. What is a ServiceAccount?**

A ServiceAccount provides an identity for processes running inside Pods.

**Q8. What is the difference between Role and ClusterRole?**

Role is Namespace-scoped, while ClusterRole is cluster-scoped.

**Q9. What is the difference between RoleBinding and ClusterRoleBinding?**

RoleBinding grants permissions within one Namespace, while ClusterRoleBinding grants permissions cluster-wide.

**Q10. How do you check whether a user can access Pods?**

Use:

`kubectl auth can-i get pods`

## 21. Summary

- Namespaces organize Kubernetes resources.
- RBAC controls access to Kubernetes resources.
- Roles define Namespace-level permissions.
- RoleBindings assign permissions to subjects.
- ClusterRoles define reusable cluster-level permission sets.
- ClusterRoleBindings grant permissions cluster-wide.
- ServiceAccounts provide identities to applications.
- Least-privilege access is essential for Kubernetes security.
