# Kubernetes ConfigMaps and Secrets

## 1. What is a ConfigMap?

A ConfigMap is a Kubernetes object used to store non-sensitive application configuration data as key-value pairs.

Examples:
- Application environment.
- Database hostname.
- Application port.
- Feature settings.

## 2. Why Do We Use ConfigMaps?

- Separate configuration from application code.
- Manage application settings centrally.
- Reuse configuration across multiple Pods.
- Update configuration without rebuilding container images.

## 3. ConfigMap YAML Example

Create a file named `configmap.yaml`.

```yaml
apiVersion: v1
kind: ConfigMap
metadata:
  name: app-config
data:
  APP_ENV: production
  APP_PORT: "8080"
  DB_HOST: database-service
```

## 4. What is a Kubernetes Secret?

A Secret is a Kubernetes object designed to store sensitive information such as passwords, tokens, and credentials.

Examples:
- Database passwords.
- API tokens.
- Authentication credentials.
- TLS certificates and keys.

**Important:** Kubernetes Secrets are base64-encoded by default, not automatically encrypted. Configure encryption at rest and restrict access using RBAC.

## 5. Secret YAML Example

Create a file named `secret.yaml`.

```yaml
apiVersion: v1
kind: Secret
metadata:
  name: app-secret
type: Opaque
stringData:
  DB_USERNAME: appuser
  DB_PASSWORD: replace-with-a-secure-password
```

Do not commit real credentials to GitHub.

## 6. Using ConfigMap as Environment Variables

Example:

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: config-demo
spec:
  containers:
    - name: app
      image: nginx
      envFrom:
        - configMapRef:
            name: app-config
```

## 7. Using Secret as Environment Variables

Example:

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: secret-demo
spec:
  containers:
    - name: app
      image: nginx
      envFrom:
        - secretRef:
            name: app-secret
```

## 8. Important Kubernetes Commands

```bash
# Create a ConfigMap
kubectl create configmap app-config --from-literal=APP_ENV=production

# List ConfigMaps
kubectl get configmaps

# Describe a ConfigMap
kubectl describe configmap app-config

# Create a Secret
kubectl create secret generic app-secret --from-literal=DB_PASSWORD='example-password'

# List Secrets
kubectl get secrets

# Describe a Secret
kubectl describe secret app-secret

# Apply configuration files
kubectl apply -f configmap.yaml
kubectl apply -f secret.yaml

# Delete a ConfigMap
kubectl delete configmap app-config
```

Avoid passing real secrets directly in shell commands because they may be exposed in shell history or process information.

## 9. ConfigMap vs Secret

| ConfigMap | Secret |
|---|---|
| Stores non-sensitive configuration | Stores sensitive configuration |
| Stores plain key-value data | Stores base64-encoded data by default |
| Used for application settings | Used for credentials and tokens |
| Not intended for confidential data | Requires additional security controls |

## 10. Best Practices

- Never commit real credentials to GitHub.
- Enable encryption at rest for Kubernetes Secrets.
- Apply least-privilege RBAC permissions.
- Use an external secret manager when appropriate.
- Avoid exposing secrets in logs.
- Rotate credentials regularly.
- Restrict access to sensitive namespaces and resources.

## 11. ConfigMaps and Secrets in DevOps

They are useful for:

- Managing application configurations.
- Separating development and production settings.
- Managing database connection details.
- Providing application environment variables.
- Securely handling credentials.

## 12. Interview Questions

**Q1. What is a ConfigMap?**

A ConfigMap stores non-sensitive configuration data in Kubernetes.

**Q2. What is a Secret?**

A Secret is a Kubernetes object designed to store sensitive information.

**Q3. What is the difference between ConfigMap and Secret?**

ConfigMap stores non-sensitive settings, while Secret is intended for sensitive information.

**Q4. Is Kubernetes Secret automatically encrypted?**

No. Secret data is base64-encoded by default. Encryption at rest must be configured separately.

**Q5. How can we use a ConfigMap inside a Pod?**

It can be consumed through environment variables or mounted as a volume.

**Q6. What is RBAC?**

Role-Based Access Control manages permissions for users and service accounts in Kubernetes.

## 13. Practical Lab

Practical implementation will be covered later:

- Create a ConfigMap.
- Create a Kubernetes Secret.
- Inject configuration into Pods.
- Mount ConfigMaps as volumes.
- Configure Secret access.
- Explore Kubernetes RBAC.
