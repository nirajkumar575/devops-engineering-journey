# Kubernetes Security Best Practices

## 1. Introduction

Kubernetes Security means protecting a Kubernetes cluster, its applications, workloads, network communication, and sensitive information from unauthorized access and attacks.

Security is an important responsibility of a DevOps Engineer.

## 2. Important Areas of Kubernetes Security

Kubernetes security can be divided into several areas:

- API Server Security
- Authentication and Authorization
- RBAC
- Pod and Container Security
- Network Security
- Secrets Management
- Image Security
- Cluster Monitoring

## 3. RBAC Security

RBAC stands for Role-Based Access Control.

It controls who can access Kubernetes resources and what actions they can perform.

### Important RBAC Resources

| Resource | Purpose |
|---|---|
| Role | Defines namespace-level permissions |
| ClusterRole | Defines cluster-level or reusable permissions |
| RoleBinding | Assigns permissions within a namespace |
| ClusterRoleBinding | Assigns permissions across the cluster |

### Example

Create a Role that allows reading Pods:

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

### Security Best Practice

- Follow the principle of least privilege.
- Avoid unnecessary `cluster-admin` access.
- Review RoleBindings regularly.
- Use separate accounts for different applications and users.

## 4. ServiceAccount Security

A ServiceAccount provides an identity to applications running inside Pods.

Applications can use ServiceAccounts to communicate with the Kubernetes API.

### Example

```yaml
apiVersion: v1
kind: ServiceAccount
metadata:
  name: application-account
  namespace: development
automountServiceAccountToken: false
```

### Security Best Practice

- Use dedicated ServiceAccounts for applications.
- Disable automatic token mounting when the application does not need Kubernetes API access.
- Grant only required permissions.
- Use short-lived, audience-bound tokens where appropriate.

## 5. Kubernetes Secrets Security

Secrets are used to store sensitive information such as:

- Database passwords.
- API tokens.
- Authentication credentials.
- TLS certificates.

### Create a Secret

```bash
kubectl create secret generic database-secret \
  --from-literal=username=admin \
  --from-literal=password=StrongPassword123 \
  -n development
```

### View Secrets

```bash
kubectl get secrets -n development
```

### Important Security Note

Kubernetes Secrets are base64-encoded by default, not automatically encrypted.

Base64 is encoding, not encryption.

### Security Best Practices

- Enable encryption at rest for Secrets.
- Restrict Secret access through RBAC.
- Avoid committing credentials to GitHub.
- Use external secret-management systems when appropriate.
- Rotate credentials regularly.

## 6. Pod Security Standards

Kubernetes provides Pod Security Standards to define security levels for Pods.

There are three main levels:

| Level | Purpose |
|---|---|
| Privileged | Unrestricted permissions |
| Baseline | Prevents known privilege escalations |
| Restricted | Applies stronger security requirements |

### Example: Apply Restricted Policy

```bash
kubectl label namespace development \
  pod-security.kubernetes.io/enforce=restricted
```

Check namespace labels:

```bash
kubectl get namespace development --show-labels
```

Note: Existing workloads that do not satisfy the Restricted standard may be rejected when new Pods are created or existing Pods are recreated.

## 7. Container Security Context

A Security Context controls security settings for a Pod or container.

It can help prevent containers from running with unnecessary privileges.

### Example

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: secure-pod
  namespace: development
spec:
  securityContext:
    runAsNonRoot: true
    runAsUser: 1000
    seccompProfile:
      type: RuntimeDefault
  containers:
    - name: nginx
      image: nginxinc/nginx-unprivileged:1.27
      securityContext:
        allowPrivilegeEscalation: false
        readOnlyRootFilesystem: true
        capabilities:
          drop:
            - ALL
      ports:
        - containerPort: 8080
```

This example uses an unprivileged NGINX image and applies restrictive container settings.

## 8. Network Policies

Network Policies control network traffic between Pods and other network endpoints.

They can restrict:

- Incoming traffic (Ingress).
- Outgoing traffic (Egress).
- Communication between application components.

### Example: Restrict Incoming Traffic

```yaml
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: allow-frontend
  namespace: development
spec:
  podSelector:
    matchLabels:
      app: backend
  policyTypes:
    - Ingress
  ingress:
    - from:
        - podSelector:
            matchLabels:
              app: frontend
      ports:
        - protocol: TCP
          port: 8080
```

This policy allows incoming TCP traffic on port 8080 to backend Pods only from frontend Pods selected by the policy.

**Important:** Network Policies require a network plugin that supports their enforcement.

## 9. Container Image Security

Container images can contain outdated packages, vulnerabilities, or malicious software.

### Security Best Practices

- Use trusted image registries.
- Scan images for vulnerabilities.
- Avoid unnecessary packages.
- Use specific image tags or immutable digests.
- Keep base images updated.
- Avoid using the `latest` tag in production.
- Verify image provenance and signatures where supported.

### Example: Check Container Image

```bash
kubectl get pods -n development \
  -o jsonpath='{.items[*].spec.containers[*].image}'
```

## 10. Kubernetes API Server Security

The API Server is the main entry point for Kubernetes management operations.

### Security Best Practices

- Enable strong authentication.
- Use RBAC authorization.
- Protect API Server access.
- Use encrypted communication with TLS.
- Restrict network access to the API Server.
- Monitor audit logs.
- Avoid exposing the API Server publicly without proper controls.

## 11. Kubernetes Security Checklist

| Security Area | Recommended Action |
|---|---|
| RBAC | Apply least privilege |
| ServiceAccounts | Use dedicated identities |
| Secrets | Enable encryption at rest |
| Pods | Apply Pod Security Standards |
| Containers | Run as non-root |
| Network | Configure Network Policies |
| Images | Scan for vulnerabilities |
| API Server | Secure authentication and access |
| Monitoring | Review audit logs and events |

## 12. Useful Security Commands

Check ServiceAccounts:

```bash
kubectl get serviceaccounts -A
```

Check Roles:

```bash
kubectl get roles -A
```

Check ClusterRoles:

```bash
kubectl get clusterroles
```

Check RoleBindings:

```bash
kubectl get rolebindings -A
```

Check Network Policies:

```bash
kubectl get networkpolicies -A
```

Check Pod Security Context:

```bash
kubectl get pods -n development -o yaml
```

Check whether a ServiceAccount can perform an action:

```bash
kubectl auth can-i list pods \
  --namespace development \
  --as=system:serviceaccount:development:application-account
```

## 13. Common Interview Questions

**Q1. What is Kubernetes Security?**

It is the practice of protecting Kubernetes clusters, applications, workloads, and sensitive information.

**Q2. What is RBAC?**

RBAC controls access to Kubernetes resources using assigned roles and permissions.

**Q3. Are Kubernetes Secrets encrypted by default?**

No. They are base64-encoded by default. Encryption at rest must be configured separately.

**Q4. What is a Security Context?**

It defines security settings for a Pod or container, such as user ID, privilege escalation, and Linux capabilities.

**Q5. What is a Network Policy?**

A Network Policy controls network communication between Pods and other endpoints.

**Q6. Why should containers run as non-root?**

Running as non-root reduces the impact of a container compromise.

**Q7. What are Pod Security Standards?**

They define three security levels: Privileged, Baseline, and Restricted.

## 14. Practical Lab

1. Create a development namespace.
2. Create a dedicated ServiceAccount.
3. Configure restricted RBAC permissions.
4. Create a Kubernetes Secret.
5. Configure a Pod with a non-root Security Context.
6. Apply a Pod Security Standard.
7. Create a Network Policy.
8. Verify access restrictions.

## Conclusion

Kubernetes Security protects applications, infrastructure, and sensitive information.

RBAC, Secrets, Pod Security Standards, Network Policies, and secure container configurations are essential for production-ready Kubernetes environments.
