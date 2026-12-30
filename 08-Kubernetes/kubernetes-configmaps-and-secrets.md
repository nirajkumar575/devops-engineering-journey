# Kubernetes ConfigMaps and Secrets

## 1. Introduction

Applications often need configuration values such as:

- Database connection settings
- Application environment
- API endpoints
- Feature flags
- Database credentials
- API tokens

Kubernetes provides two resources to manage application configuration:

1. ConfigMap
2. Secret

## 2. What is a ConfigMap?

A ConfigMap is a Kubernetes resource used to store non-sensitive configuration data as key-value pairs.

Examples:

- Application environment
- Database hostname
- Application port
- Log level
- Configuration files

ConfigMaps separate application configuration from container images.

### Example: ConfigMap YAML

```yaml
apiVersion: v1
kind: ConfigMap
metadata:
  name: app-config
data:
  APP_ENV: production
  APP_PORT: "8080"
  LOG_LEVEL: info
```

Create the ConfigMap:

```bash
kubectl apply -f configmap.yaml
```

Verify:

```bash
kubectl get configmaps
```

View details:

```bash
kubectl describe configmap app-config
```

## 3. Using ConfigMap in a Pod

A ConfigMap can provide configuration to containers through:

- Environment variables
- Environment variable collections
- Mounted files

### Method 1: Using Individual Environment Variables

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: configmap-pod
spec:
  containers:
    - name: app
      image: nginx
      env:
        - name: APP_ENV
          valueFrom:
            configMapKeyRef:
              name: app-config
              key: APP_ENV
```

### Method 2: Using envFrom

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: configmap-env-pod
spec:
  containers:
    - name: app
      image: nginx
      envFrom:
        - configMapRef:
            name: app-config
```

This loads all ConfigMap keys as environment variables.

### Method 3: Mounting ConfigMap as Files

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: configmap-volume-pod
spec:
  containers:
    - name: app
      image: nginx
      volumeMounts:
        - name: config-volume
          mountPath: /etc/app-config
  volumes:
    - name: config-volume
      configMap:
        name: app-config
```

Each ConfigMap key becomes a file in the mounted directory.

## 4. What is a Secret?

A Secret is a Kubernetes resource designed to store sensitive information.

Examples:

- Database passwords
- API tokens
- Authentication credentials
- TLS certificates
- Private keys

Secrets help separate sensitive configuration from application images and ordinary configuration.

Important: Kubernetes Secret values are base64-encoded by default. Base64 is encoding, not encryption.

Secret data is not automatically protected at rest in every Kubernetes cluster. Production clusters should use encryption at rest, strict RBAC permissions, and appropriate secret-management solutions.

## 5. Creating a Secret

### Method 1: Using kubectl

```bash
kubectl create secret generic db-secret \
  --from-literal=username=admin \
  --from-literal=password=REPLACE_WITH_SECURE_PASSWORD
```

Verify:

```bash
kubectl get secrets
```

Describe:

```bash
kubectl describe secret db-secret
```

Avoid displaying actual secret values in terminal output, screenshots, logs, or shared documentation.

### Method 2: Using YAML

```yaml
apiVersion: v1
kind: Secret
metadata:
  name: app-secret
type: Opaque
data:
  username: YWRtaW4=
  password: REPLACE_WITH_BASE64_ENCODED_PLACEHOLDER
```

The example is a template. Replace the password placeholder with a valid base64-encoded value before applying it. Never commit real credentials to GitHub.

Apply:

```bash
kubectl apply -f secret.yaml
```

## 6. Using Secret in a Pod

### Method 1: Using Individual Environment Variables

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: secret-pod
spec:
  containers:
    - name: app
      image: nginx
      env:
        - name: DB_USERNAME
          valueFrom:
            secretKeyRef:
              name: db-secret
              key: username
        - name: DB_PASSWORD
          valueFrom:
            secretKeyRef:
              name: db-secret
              key: password
```

### Method 2: Using envFrom

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: secret-env-pod
spec:
  containers:
    - name: app
      image: nginx
      envFrom:
        - secretRef:
            name: db-secret
```

### Method 3: Mounting Secret as Files

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: secret-volume-pod
spec:
  containers:
    - name: app
      image: nginx
      volumeMounts:
        - name: secret-volume
          mountPath: /etc/app-secrets
          readOnly: true
  volumes:
    - name: secret-volume
      secret:
        secretName: db-secret
```

Secret keys become files inside the mounted directory.

## 7. ConfigMap vs Secret

| Feature | ConfigMap | Secret |
|---|---|---|
| Purpose | Non-sensitive configuration | Sensitive information |
| Data | Key-value pairs | Key-value pairs |
| Base64 encoding | Not required | Used by default for data |
| Encryption | Not intended for secrets | Requires appropriate cluster configuration |
| Examples | App settings, log level | Passwords, tokens |
| Pod integration | Env variables and volumes | Env variables and volumes |

## 8. Updating ConfigMaps and Secrets

Update a ConfigMap:

```bash
kubectl edit configmap app-config
```

Update a Secret:

```bash
kubectl edit secret db-secret
```

Important behavior:

- Environment variables do not automatically update inside already-running containers.
- Mounted ConfigMap and Secret volumes can receive updates eventually.
- Applications may need to reload configuration or restart to use changed values.
- Secret volumes mounted using `subPath` do not receive automatic updates.

For Deployments, a controlled rollout restart can be used when the application must reload environment-based configuration:

```bash
kubectl rollout restart deployment/my-app
```

## 9. Important kubectl Commands

```bash
kubectl get configmaps
```

```bash
kubectl get secrets
```

```bash
kubectl describe configmap app-config
```

```bash
kubectl describe secret db-secret
```

```bash
kubectl create configmap app-config --from-literal=APP_ENV=production
```

```bash
kubectl create secret generic db-secret --from-literal=username=admin
```

```bash
kubectl delete configmap app-config
```

```bash
kubectl delete secret db-secret
```

## 10. Security Best Practices

1. Never commit passwords, API keys, or tokens to GitHub.
2. Use Kubernetes Secrets for sensitive configuration.
3. Remember that base64 encoding is not encryption.
4. Enable encryption at rest for Kubernetes Secrets.
5. Apply RBAC with least-
