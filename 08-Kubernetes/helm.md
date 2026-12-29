# Kubernetes Helm

## 1. What is Helm?

Helm is a package manager for Kubernetes.

It helps install, configure, upgrade, and manage Kubernetes applications using reusable packages called Helm Charts.

Helm simplifies Kubernetes application deployment.

## 2. Why Use Helm?

Without Helm, DevOps Engineers often manage multiple Kubernetes YAML files manually.

Helm helps with:

- Simplified application deployment.
- Reusable Kubernetes configurations.
- Environment-specific configuration.
- Application version management.
- Easy upgrades and rollbacks.
- Managing complex applications.

## 3. What is a Helm Chart?

A Helm Chart is a collection of files that describes a Kubernetes application.

A chart usually contains:

- Deployment configuration.
- Service configuration.
- ConfigMap configuration.
- Ingress configuration.
- Default application values.

## 4. Helm Architecture

```text
          Helm Client
               |
               v
          Helm Chart
               |
               v
          values.yaml
               |
               v
       Kubernetes Templates
               |
               v
       Kubernetes Manifests
               |
               v
        Kubernetes Cluster
```

## 5. Install Helm

Helm installation depends on the operating system.

Official installation documentation:

https://helm.sh/docs/intro/install/

Verify installation:

```bash
helm version
```

## 6. Important Helm Commands

Search for a chart:

```bash
helm search hub nginx
```

Add a Helm repository:

```bash
helm repo add bitnami https://charts.bitnami.com/bitnami
```

Update repositories:

```bash
helm repo update
```

List repositories:

```bash
helm repo list
```

Search charts in a repository:

```bash
helm search repo nginx
```

## 7. Install an Application Using Helm

Example:

```bash
helm install my-nginx bitnami/nginx \
  --namespace development \
  --create-namespace
```

This installs an NGINX application using the selected chart.

Check Helm releases:

```bash
helm list -n development
```

Check Kubernetes resources:

```bash
kubectl get all -n development
```

Note: Chart availability and required configuration can change. Review chart documentation and values before deploying.

## 8. What is a Helm Release?

A Release is an installed instance of a Helm Chart.

For example, the same chart can be installed multiple times with different release names.

```bash
helm install frontend bitnami/nginx -n development
```

```bash
helm install backend bitnami/nginx -n development
```

Here, `frontend` and `backend` are separate Helm releases.

## 9. Create a Helm Chart

Create a new chart:

```bash
helm create myapp
```

This creates a directory structure:

```text
myapp/
├── Chart.yaml
├── values.yaml
├── charts/
├── templates/
│   ├── deployment.yaml
│   ├── service.yaml
│   ├── ingress.yaml
│   ├── hpa.yaml
│   ├── serviceaccount.yaml
│   └── _helpers.tpl
└── .helmignore
```

## 10. Important Helm Files

### Chart.yaml

Contains chart metadata such as:

- Chart name.
- Chart version.
- Application version.
- Description.

Example:

```yaml
apiVersion: v2
name: myapp
description: A Helm chart for Kubernetes application
type: application
version: 0.1.0
appVersion: "1.0.0"
```

### values.yaml

Contains default configuration values.

Example:

```yaml
replicaCount: 2

image:
  repository: nginx
  tag: "1.27"
  pullPolicy: IfNotPresent

service:
  type: ClusterIP
  port: 80
```

### templates/

Contains Kubernetes YAML templates.

Helm uses Go templates to generate Kubernetes manifests using values from `values.yaml`.

## 11. Example Deployment Template

Create or edit `templates/deployment.yaml`:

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
        - name: myapp
          image: "{{ .Values.image.repository }}:{{ .Values.image.tag }}"
          ports:
            - containerPort: 80
```

Helm replaces template expressions with configured values when rendering the chart.

## 12. Install Your Own Helm Chart

From the directory containing the `myapp` chart:

```bash
helm install my-release ./myapp -n development --create-namespace
```

Check release:

```bash
helm list -n development
```

## 13. Upgrade a Helm Release

Change values or templates and run:

```bash
helm upgrade my-release ./myapp -n development
```

You can also override a value:

```bash
helm upgrade my-release ./myapp \
  --set replicaCount=3 \
  -n development
```

## 14. Rollback a Helm Release

Check release history:

```bash
helm history my-release -n development
```

Rollback to a previous revision:

```bash
helm rollback my-release 1 -n development
```

Helm creates a new release revision when performing a rollback.

## 15. Uninstall a Helm Release

```bash
helm uninstall my-release -n development
```

Check remaining releases:

```bash
helm list -n development
```

## 16. Helm vs kubectl

| Feature | Helm | kubectl |
|---|---|---|
| Purpose | Package management | Cluster management |
| Deployment | Chart-based | YAML-based |
| Configuration | values.yaml | Manifest files |
| Upgrades | helm upgrade | Apply updated manifests |
| Rollback | helm rollback | Rollout undo for supported resources |
| Reusability | Helm Charts | Reusable manifests with separate tooling |

## 17. Helm in DevOps CI/CD

Helm can be used in CI/CD pipelines to deploy applications automatically.

Example workflow:

1. Developer pushes code to GitHub.
2. CI pipeline builds the application.
3. Docker image is created.
4. Image is pushed to a container registry.
5. CD pipeline updates the Helm chart image tag.
6. Helm deploys the application to Kubernetes.
7. Deployment status is verified.

## 18. Useful Helm Commands

| Command | Purpose |
|---|---|
| `helm version` | Check Helm version |
| `helm create myapp` | Create a chart |
| `helm repo add` | Add a repository |
| `helm repo update` | Update repositories |
| `helm search hub` | Search Artifact Hub |
| `helm install` | Install a release |
| `helm upgrade` | Upgrade a release |
| `helm rollback` | Roll back a release |
| `helm list` | List releases |
| `helm uninstall` | Remove a release |
| `helm template` | Render templates locally |
| `helm lint` | Validate a chart |

## 19. Best Practices

- Use version-controlled Helm Charts.
- Maintain separate values files for development, staging, and production.
- Validate charts using `helm lint`.
- Review rendered manifests using `helm template`.
- Avoid storing passwords directly in `values.yaml`.
- Pin chart and application versions.
- Test upgrades and rollbacks.
- Use meaningful release names.
- Keep chart dependencies updated.

## 20. Common Interview Questions

**Q1. What is Helm?**

Helm is a package manager for Kubernetes used to install and manage applications through Helm Charts.

**Q2. What is a Helm Chart?**

A Helm Chart is a collection of files that defines and packages a Kubernetes application.

**Q3. What is values.yaml?**

It contains default configuration values used by chart templates.

**Q4. What is a Helm Release?**

A Release is an installed instance of a Helm Chart.

**Q5. What is the difference between helm install and helm upgrade?**

`helm install` creates a new release, while `helm upgrade` updates an existing release.

**Q6. How do you roll back a Helm release?**

Use `helm rollback` with the release name and target revision.

**Q7. Why is Helm useful in CI/CD?**

It makes application deployment repeatable, configurable, and easier to automate.

## 21. Practical Lab

1. Install Helm.
2. Verify the Helm version.
3. Add a chart repository.
4. Search for an NGINX chart.
5. Install NGINX using Helm.
6. Create your own chart using `helm create`.
7. Customize `values.yaml`.
8. Deploy your chart.
9. Upgrade the release.
10. Practice rollback and uninstall.

## Conclusion

Helm simplifies Kubernetes application management by packaging Kubernetes resources into reusable charts.

It is widely used in DevOps CI/CD pipelines for repeatable and manageable application deployments.
