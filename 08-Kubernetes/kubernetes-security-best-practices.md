# Kubernetes Security Best Practices

## 1. Introduction

Kubernetes Security focuses on protecting Kubernetes clusters, workloads, applications, APIs, and sensitive information from unauthorized access and attacks.

Security should be implemented at every layer:

- Cluster security
- API server security
- Authentication and authorization
- Pod and container security
- Network security
- Secrets management
- Image and supply chain security
- Monitoring and auditing

## 2. Kubernetes Security Layers

Important Kubernetes security layers include:

1. **Infrastructure Security:** Secure the servers, nodes, and underlying infrastructure.
2. **Cluster Security:** Protect the Kubernetes control plane and API server.
3. **Access Control:** Apply authentication and RBAC authorization.
4. **Workload Security:** Secure Pods, containers, and deployments.
5. **Network Security:** Restrict communication using Network Policies.
6. **Data Security:** Protect Secrets and persistent data.
7. **Monitoring:** Monitor cluster activities and security events.

## 3. Role-Based Access Control (RBAC)

RBAC controls what users and service accounts can do inside a Kubernetes cluster.

Important RBAC resources:

- Role
- RoleBinding
- ClusterRole
- ClusterRoleBinding
- ServiceAccount

Example: Create a read-only Role.

```yaml
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  namespace: development
  name: pod-reader
rules:
  - apiGroups: [""]
    resources: ["pods"]
    verbs: ["get", "list", "watch"]
```

Apply the Role:

```bash
kubectl apply -f pod-reader-role.yaml
```

**Best Practices:**

- Follow the principle of least privilege.
- Avoid assigning cluster-admin permissions unnecessarily.
- Use dedicated ServiceAccounts for applications.
- Review RoleBindings and ClusterRoleBindings regularly.
- Remove unused access permissions.

## 4. Pod Security Standards

Kubernetes provides Pod Security Standards to define security levels for Pods.

There are three main levels:

### Privileged

- Provides minimal restrictions.
- Allows workloads that need broad permissions.
- Should be avoided for normal application workloads.

### Baseline

- Prevents known privilege escalations.
- Allows commonly used container configurations.
- Suitable for general workloads.

### Restricted

- Enforces strong security restrictions.
- Requires secure container configurations.
- Recommended for security-sensitive workloads.

Example: Enforce the Restricted policy on a namespace.

```bash
kubectl label namespace development \
  pod-security.kubernetes.io/enforce=restricted
```

Check namespace labels:

```bash
kubectl get namespace development --show-labels
```

## 5. Secure Pod and Container Configuration

Containers should run with minimum required privileges.

Example secure Pod configuration:

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: secure-nginx
spec:
  securityContext:
    runAsNonRoot: true
    runAsUser: 1000
    seccompProfile:
      type: RuntimeDefault
  containers:
    - name: nginx
      image: nginxinc/nginx-unprivileged:stable
      ports:
        - containerPort: 8080
      securityContext:
        allowPrivilegeEscalation: false
        readOnlyRootFilesystem: true
        capabilities:
          drop:
            - ALL
```

Important security settings:

- `runAsNonRoot`: Prevents the container from running as root.
- `runAsUser`: Specifies the user ID.
- `allowPrivilegeEscalation`: Prevents processes from gaining additional privileges.
- `readOnlyRootFilesystem`: Makes the container root filesystem read-only.
- `capabilities.drop`: Removes unnecessary Linux capabilities.
- `seccompProfile`: Restricts system calls.

Note: A read-only filesystem may require writable volumes for application temporary files and other runtime data. Always test the application configuration.

## 6. Kubernetes Secrets Security

Kubernetes Secrets store sensitive information such as:

- Database passwords
- API tokens
- Application credentials
- TLS certificates

Important security practices:

- Never commit passwords or tokens to Git.
- Enable encryption at rest for Secrets.
- Restrict Secret access using RBAC.
- Avoid exposing Secrets through logs.
- Use external secret managers where appropriate.
- Rotate credentials regularly.

Important: Kubernetes Secret values are Base64 encoded by default. Base64 is encoding, not encryption.

Example:

```bash
kubectl create secret generic database-secret \
  --from-literal=username=appuser \
  --from-literal=password='CHANGE_ME'
```

View Secret metadata:

```bash
kubectl describe secret database-secret
```

Avoid unnecessarily printing decoded Secret values in terminal logs or shared environments.

## 7. Network Security and Network Policies

Network Policies control communication between Pods and network endpoints.

They can restrict:

- Incoming traffic (Ingress)
- Outgoing traffic (Egress)
- Pod-to-Pod communication

Example: Allow only Pods with the label `role=frontend` to access backend Pods on TCP port 8080.

```yaml
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: backend-network-policy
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
              role: frontend
      ports:
        - protocol: TCP
          port: 8080
```

Apply the policy:

```bash
kubectl apply -f backend-network-policy.yaml
```

Important: Network Policies require a compatible network plugin (CNI) that supports their enforcement. Creating a NetworkPolicy does not guarantee traffic isolation if the networking implementation does not support it.

## 8. Container Image Security

Container images may contain vulnerable packages, outdated libraries, or malicious components.

Best Practices:

- Use trusted image registries.
- Prefer minimal base images.
- Avoid using the `latest` tag in production.
- Scan images for vulnerabilities.
- Keep base images updated.
- Use image signing and verification where supported.
- Use immutable image digests for production deployments.

Example:

```bash
docker pull nginx:1.27
```

Scan an image using Trivy:

```bash
trivy image nginx:1.27
```

Use an approved image version or digest in Kubernetes manifests.

## 9. API Server and Cluster Security

The Kubernetes API server is the main entry point for cluster management.

Security Best Practices:

- Restrict API server access.
- Use strong authentication.
- Enable appropriate authorization controls.
- Use TLS for secure communication.
- Keep Kubernetes components updated.
- Enable audit logging.
- Secure etcd access and backups.
- Avoid exposing the control plane publicly unless required.

## 10. Namespace Isolation

Namespaces help separate applications and teams.

Example:

```bash
kubectl create namespace development
kubectl create namespace testing
kubectl create namespace production
```

Best Practices:

- Separate workloads by environment.
- Apply RBAC permissions per namespace.
- Use ResourceQuotas and LimitRanges.
- Apply appropriate Network Policies.
- Avoid unnecessary cross-namespace access.

Namespaces provide logical separation, not complete security isolation by themselves.

## 11. Resource Limits and Security

Resource limits help protect the cluster from resource exhaustion.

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

Best Practices:

- Define CPU and memory requests.
- Set appropriate resource limits.
- Use ResourceQuotas for namespaces.
- Monitor unusual resource consumption.

## 12. Security Monitoring and Auditing

Security monitoring helps identify suspicious activities and unauthorized access.

Useful tools:

- Kubernetes Audit Logs
- Prometheus
- Grafana
- Falco
- Trivy
- Cloud-native security monitoring services

Monitor:

- Failed authentication attempts
- Unauthorized API requests
- Privileged container creation
- Unexpected Pod changes
- Suspicious network traffic
- Secret access patterns

## 13. Kubernetes Security Checklist

Before deploying workloads to production, verify:

- [ ] RBAC permissions follow least privilege.
- [ ] Unnecessary cluster-admin access is removed.
- [ ] Pods run as non-root users where possible.
- [ ] Privilege escalation is disabled.
- [ ] Unnecessary Linux capabilities are dropped.
- [ ] Read-only root filesystem is enabled where practical.
- [ ] Secrets are not stored in source code.
- [ ] Secret encryption at rest is configured.
- [ ] Network Policies are applied and enforced.
- [ ] Container images are scanned.
- [ ] Trusted image registries are used.
- [ ] Resource requests and limits are configured.
- [ ] API server access is restricted.
- [ ] Audit logging is enabled.
- [ ] Kubernetes components are regularly updated.

## 14. Real-World DevOps Scenario

A company runs frontend and backend applications in a Kubernetes production cluster.

The DevOps Engineer implements the following security measures:

1. Creates separate namespaces for production and development.
2. Configures RBAC for developers and operations teams.
3. Runs application containers as non-root users.
4. Restricts frontend and backend communication using Network Policies.
5. Stores database credentials in Kubernetes Secrets or an external secret manager.
6. Scans container images before deployment.
7. Configures CPU and memory limits.
8. Enables monitoring and audit logging.

These measures reduce security risks and improve production reliability.

## 15. Interview Questions

**Q1. What is Kubernetes RBAC?**

RBAC is an authorization mechanism that controls what users and ServiceAccounts can access or perform inside a Kubernetes cluster.

**Q2. What is the principle of least privilege?**

It means giving users and applications only the minimum permissions required to perform their tasks.

**Q3. Are Kubernetes Secrets encrypted by default?**

Secret values are Base64 encoded. Encryption at rest must be configured appropriately to protect stored Secret data.

**Q4. What is a Network Policy?**

A Network Policy controls network communication between Pods and other network endpoints.

**Q5. What are Pod Security Standards?**

They define three security levels: Privileged, Baseline, and Restricted.

**Q6. Why should containers not run as root?**

Running as a non-root user reduces the potential impact of container compromise.

**Q7. What is image scanning?**

Image scanning identifies known vulnerabilities and security issues in container images.

**Q8. What is Kubernetes audit logging?**

Audit logging records API server activities to help administrators monitor and investigate cluster operations.

## 16. Conclusion

Kubernetes security is an essential part of production DevOps operations.

A secure Kubernetes environment requires proper access control, secure container configurations, network isolation, Secrets management, image scanning, and continuous monitoring.

DevOps Engineers should implement security throughout the application deployment lifecycle rather than treating it as a final step.
