# Kubernetes Helm

## 1. Introduction

Helm is a package manager for Kubernetes.

It simplifies the deployment, configuration, and management of Kubernetes applications.

Instead of manually maintaining multiple Kubernetes YAML files, Helm allows DevOps engineers to package application resources into reusable Charts.

Helm helps automate application deployment and lifecycle management.

## 2. What is Helm?

Helm is a tool used to manage Kubernetes applications through reusable packages called Charts.

It helps developers and DevOps engineers:

- Install Kubernetes applications.
- Upgrade application deployments.
- Roll back to previous releases.
- Manage application configurations.
- Reuse deployment templates.
- Share application packages.

## 3. Important Helm Concepts

### A. Helm Chart

A Chart is a collection of files that defines a Kubernetes application.

A Chart can contain:

- Deployment templates
- Service templates
- ConfigMap templates
- Secret templates
- ServiceAccount templates
- Configuration values

### B. Helm Release

A Release is an installed instance of a Helm Chart.

The same Chart can be installed multiple times with different release names and configurations.

Example:

```bash
helm install web-app bitnami/nginx
```

Here:

- `web-app` is the Release name.
- `bitnami/nginx` identifies the Chart.

### C. Helm Repository

A Helm Repository is a location where Helm Charts are stored and distributed.

Repositories help users discover and install reusable Charts.

### D. values.yaml

The `values.yaml` file contains configurable values used by Chart templates.

Examples:

- Container image
- Replica count
- Service type
- Resource requests and limits
- Application settings

### E. Helm Templates

Templates are Kubernetes YAML files that contain Helm template expressions.

Helm processes these templates using the supplied values to generate Kubernetes manifests.

## 4. Helm Architecture

The Helm workflow includes:

1. Helm CLI
2. Chart Repository
3. Helm Chart
4. values.yaml
5. Template rendering
6. Kubernetes API Server
7. Kubernetes resources

Helm 3 communicates with the Kubernetes API Server using the configured Kubernetes credentials.

Unlike Helm 2, Helm 3 does not require Tiller.

## 5. Helm Installation

Helm can be installed on Linux, Windows, macOS, or through supported package managers.

Official installation documentation:

https://helm.sh/docs/intro/install/

Verify installation:

```bash
helm version
```

Check available commands:

```bash
helm help
```

## 6. Adding a Helm Repository

Add the Bitnami Chart repository:

```bash
helm repo add bitnami https://charts.bitnami.com/bitnami
```

Update repository information:

```bash
helm repo update
```

List repositories:

```bash
helm repo list
```

Search for a Chart:

```bash
helm search repo nginx
```

Show available Chart versions:

```bash
helm search repo bitnami/nginx --versions
```

Always verify the Chart source and version before installing it.

## 7. Installing an Application Using Helm

Install an NGINX Chart:

```bash
helm install web-app bitnami/nginx
```

Here:

- `web-app` is the Release name.
- `bitnami/nginx` is the Chart reference.

Check installed Releases:

```bash
helm list
```

List Releases across all Namespaces:

```bash
helm list -A
```

Check Kubernetes resources:

```bash
kubectl get pods
```

```bash
kubectl get services
```

## 8. Installing Helm Chart in a Specific Namespace

Create a Namespace:

```bash
kubectl create namespace production
```

Install a Chart:

```bash
helm install web-app bitnami/nginx -n production
```

Create the Namespace automatically if it does not exist:

```bash
helm install web-app bitnami/nginx \
  --namespace production \
  --create-namespace
```

Verify:

```bash
helm list -n production
```

## 9. Understanding values.yaml

The `values.yaml` file controls the configuration of a Helm Chart.

Example:

```yaml
replicaCount: 2

image:
  repository: nginx
  tag: "1.27"

service:
  type: ClusterIP
  port: 80
```

The exact structure of `values.yaml` depends on the Chart.

You should inspect the Chart's default values before modifying them.

View default values:

```bash
helm show values bitnami/nginx
```

Save default values to a file:

```bash
helm show values bitnami/nginx > values.yaml
```

Install using a custom values file:

```bash
helm install web-app bitnami/nginx -f values.yaml
```

Important: The values file must match the Chart's expected configuration structure.

## 10. Upgrading a Helm Release

Helm allows DevOps engineers to update an installed application.

Example:

```bash
helm upgrade web-app bitnami/nginx
```

Upgrade using a custom values file:

```bash
helm upgrade web-app bitnami/nginx -f values.yaml
```

Install if the Release does not already exist:

```bash
helm upgrade --install web-app bitnami/nginx -f values.yaml
```

Check Release status:

```bash
helm status web-app
```

## 11. Rolling Back a Helm Release

Helm maintains Release revision history.

Check history:

```bash
helm history web-app
```

Rollback to the previous revision:

```bash
helm rollback web-app 1
```

Verify:

```bash
helm status web-app
```

Rollback can help recover from an unsuccessful application upgrade.

However, rollback does not automatically reverse external database changes or other actions outside the resources managed by the Release.

## 12. Uninstalling a Helm Release

Remove an installed Release:

```bash
helm uninstall web-app
```

Remove a Release from a specific Namespace:

```bash
helm uninstall web-app -n production
```

Verify:

```bash
helm list -A
```

Review remaining resources and persistent data separately. Do not assume every externally provisioned resource or retained volume will be deleted automatically.

## 13. Creating a Custom Helm Chart

Create a new Chart:

```bash
helm create my-app
```

This generates a Chart directory.

Typical structure:

```text
my-app/
├── Chart.yaml
├── values.yaml
├── charts/
├── templates/
│   ├── deployment.yaml
│   ├── service.yaml
│   ├── ingress.yaml
│   ├── serviceaccount.yaml
│   ├── hpa.yaml
│   ├── NOTES.txt
│   └── _helpers.tpl
└── .helmignore
```

### Important Files

| File | Purpose |
|---|---|
| Chart.yaml | Chart metadata |
| values.yaml | Default configuration values |
| templates/ | Kubernetes manifest templates |
| charts/ | Chart dependencies |
| _helpers.tpl | Reusable template helpers |
| .helmignore | Files excluded from packaging |

## 14. Understanding Chart.yaml

The `Chart.yaml` file contains Chart metadata.

Example:

```yaml
apiVersion: v2
name: my-app
description: A Helm chart for my application
type: application
version: 0.1.0
appVersion: "1.0.0"
```

Important fields:

- `apiVersion`: Helm Chart format version.
- `name`: Chart name.
- `description`: Chart description.
- `type`: application or library.
- `version`: Chart package version.
- `appVersion`: Application version.

## 15. Understanding Helm Templates

Helm uses Go templates to generate Kubernetes manifests.

Example Deployment template:

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: {{ .Release.Name }}
spec:
  replicas: {{ .Values.replicaCount }}
  selector:
    matchLabels:
      app: {{ .Release.Name }}
  template:
    metadata:
      labels:
        app: {{ .Release.Name }}
    spec:
      containers:
        - name: nginx
          image: "{{ .Values.image.repository }}:{{ .Values.image.tag }}"
          ports:
            - containerPort: 80
```

Explanation:

- `.Release.Name` refers to the Release name.
- `.Values.replicaCount` reads the replica count from values.yaml.
- `.Values.image.repository` reads the image repository.
- `.Values.image.tag` reads the image tag.

## 16. Rendering Helm Templates Locally

Helm can render Kubernetes YAML without installing the Chart.

Command:

```bash
helm template web-app ./my-app
```

Render with custom values:

```bash
helm template web-app ./my-app -f values.yaml
```

This helps inspect the generated Kubernetes manifests before deployment.

## 17. Validating Helm Charts

Lint a Chart:

```bash
helm lint ./my-app
```

Render manifests for inspection:

```bash
helm template web-app ./my-app
```

Validate generated manifests with Kubernetes:

```bash
helm template web-app ./my-app | kubectl apply --dry-run=server -f -
```

Server-side dry-run requires a reachable cluster and suitable permissions.

## 18. Helm Dependencies

A Chart can depend on other Charts.

Dependencies are declared in `Chart.yaml`.

Example:

```yaml
apiVersion: v2
name: my-platform
version: 1.0.0

dependencies:
  - name: nginx
    version: "18.3.0"
    repository: https://charts.bitnami.com/bitnami
```

Download dependencies:

```bash
helm dependency update ./my-platform
```

List dependencies:

```bash
helm dependency list ./my-platform
```

Use versions verified from the actual repository rather than assuming an example version is always available.

## 19. Important Helm Commands

| Command | Purpose |
|---|---|
| `helm version` | Check Helm version |
| `helm repo add` | Add Chart repository |
| `helm repo update` | Update repository information |
| `helm repo list` | List repositories |
| `helm search repo` | Search Charts |
| `helm show values` | View default values |
| `helm install` | Install a Chart |
| `helm upgrade` | Upgrade a Release |
| `helm rollback` | Roll back a Release |
| `helm uninstall` | Remove a Release |
| `helm list` | List installed Releases |
| `helm history` | View Release history |
| `helm status` | View Release status |
| `helm create` | Create a new Chart |
| `helm lint` | Validate Chart structure |
| `helm template` | Render templates locally |

## 20. Helm Security Best Practices

1. Use trusted Chart repositories.
2. Review Chart templates before installation.
3. Pin Chart versions for predictable deployments.
4. Avoid storing real passwords in Git repositories.
5. Use an appropriate external secret-management solution.
6. Review generated Kubernetes manifests.
7. Apply RBAC with least privilege.
8. Scan container images for vulnerabilities.
9. Keep Helm and Charts updated.
10. Test upgrades and rollbacks before production deployment.

Important: Helm does not automatically make sensitive values secure. Release data can contain rendered Secret manifests and sensitive configuration. Protect Kubernetes access and Helm Release storage appropriately.

## 21. DevOps Real-World Scenario

Suppose a company deploys a .NET Web API to Kubernetes.

The application requires:

- Two replicas
- Container image configuration
- CPU and Memory requests
- Service configuration
- Environment variables
- Health probes

Instead of maintaining separate YAML files manually, the DevOps engineer creates a Helm Chart.

The team can then deploy the same Chart to multiple environments.

Example:

```bash
helm upgrade --install web-api ./my-app \
  --namespace development \
  --create-namespace \
  -f values-development.yaml
```

For production:

```bash
helm upgrade --install web-api ./my-app \
  --namespace production \
  --create-namespace \
  -f values-production.yaml
```

This improves deployment consistency and configuration management.

## 22. Interview Questions

**Q1. What is Helm in Kubernetes?**

Helm is a package manager used to deploy and manage Kubernetes applications.

**Q2. What is a Helm Chart?**

A Chart is a reusable package containing Kubernetes resource templates and configuration.

**Q3. What is a Helm Release?**

A Release is an installed instance of a Helm Chart.

**Q4. What is values.yaml?**

It contains configurable values used by Chart templates.

**Q5. What is Chart.yaml?**

It contains Chart metadata such as name, version, and description.

**Q6. How do you install a Helm Chart?**

Use the `helm install` command.

**Q7. How do you upgrade a Release?**

Use the `helm upgrade` command.

**Q8. How do you roll back a Release?**

Use the `helm rollback` command.

**Q9. What is the purpose of helm lint?**

It checks a Chart for common structural and configuration issues.

**Q10. What is the difference between helm template and helm install?**

`helm template` renders manifests locally, while `helm install` installs the Chart as a Release in Kubernetes.

## 23. Summary

- Helm is a package manager for Kubernetes.
- Charts package reusable Kubernetes resources.
- Releases are installed instances of Charts.
- values.yaml manages application configuration.
- Templates generate Kubernetes manifests.
- Helm supports installation, upgrades, and rollbacks.
- Custom Charts improve deployment consistency.
- Secure Chart management is essential for production environments.
