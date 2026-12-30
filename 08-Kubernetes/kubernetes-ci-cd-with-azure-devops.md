# Kubernetes CI/CD with Azure DevOps

## 1. Introduction

Kubernetes CI/CD with Azure DevOps is the process of automating application build, testing, container image creation, and deployment to Kubernetes clusters using Azure DevOps Pipelines.

It helps DevOps Engineers deliver applications faster, consistently, and reliably.

Azure DevOps provides:

- Azure Repos for source code management.
- Azure Pipelines for CI/CD automation.
- Azure Artifacts for package management.
- Azure Boards for project tracking.
- Service Connections for secure integrations.

## 2. What is CI/CD?

CI/CD stands for Continuous Integration and Continuous Delivery or Continuous Deployment.

### Continuous Integration (CI)

CI automatically builds and tests application code whenever developers push changes to a shared repository.

Typical CI activities:

1. Checkout source code.
2. Restore dependencies.
3. Build the application.
4. Run automated tests.
5. Build a Docker image.
6. Scan the image for vulnerabilities.
7. Push the image to a container registry.

### Continuous Deployment (CD)

CD automates application deployment to Kubernetes environments.

Typical CD activities:

1. Select the approved container image.
2. Deploy Kubernetes manifests or Helm charts.
3. Verify deployment status.
4. Run health checks.
5. Monitor application availability.
6. Roll back if deployment fails.

## 3. Architecture of Kubernetes CI/CD

```text
Developer
    |
    v
Azure Repos / GitHub
    |
    v
Azure Pipelines
    |
    v
Build and Test Application
    |
    v
Build Docker Image
    |
    v
Security Scan
    |
    v
Azure Container Registry (ACR)
    |
    v
Azure Pipelines CD
    |
    v
Azure Kubernetes Service (AKS)
    |
    v
Application Running in Kubernetes
```

## 4. What is Azure Container Registry (ACR)?

Azure Container Registry is a managed private container registry service in Microsoft Azure.

It stores and manages Docker and OCI container images.

Features:

- Store container images.
- Manage image versions.
- Private registry access.
- Integration with Azure Kubernetes Service.
- Image security scanning through supported integrations.
- Authentication and authorization.

Example:

Login to Azure:

```bash
az login
```

Create a resource group:

```bash
az group create \
  --name DevOps-Kubernetes-RG \
  --location centralindia
```

Create an Azure Container Registry:

```bash
az acr create \
  --resource-group DevOps-Kubernetes-RG \
  --name myuniqueacr12345 \
  --sku Basic
```

The registry name must be globally unique and contain only supported characters.

Login to ACR:

```bash
az acr login --name myuniqueacr12345
```

Build and push an image using ACR:

```bash
az acr build \
  --registry myuniqueacr12345 \
  --image myapp:v1 \
  .
```

The ACR build command can build and push an image using Azure's build service without requiring a local Docker daemon.

## 5. What is Azure Kubernetes Service (AKS)?

Azure Kubernetes Service (AKS) is Microsoft's managed Kubernetes service.

It simplifies Kubernetes cluster deployment and management.

Features:

- Managed Kubernetes control plane.
- Container orchestration.
- Automatic scaling options.
- Integration with Azure Container Registry.
- Azure Monitor integration.
- Kubernetes workload management.

AKS is commonly used to run production containerized applications.

## 6. Connect Azure DevOps with Azure Resources

Azure DevOps needs permission to access Azure resources during deployment.

A Service Connection provides an authenticated connection between Azure DevOps and Azure.

Common service connection types:

- Azure Resource Manager Service Connection.
- Kubernetes Service Connection.

Best Practices:

- Prefer workload identity federation where supported.
- Apply least-privilege permissions.
- Avoid storing long-lived credentials in pipeline YAML.
- Restrict service connection usage to authorized pipelines.
- Review permissions regularly.

For AKS deployments, prefer secure Azure Resource Manager integration and supported authentication methods rather than storing a permanent administrator kubeconfig in the repository.

## 7. CI Pipeline for Kubernetes Application

A CI pipeline builds the application and creates a Docker image.

Example Azure Pipelines YAML:

```yaml
trigger:
  branches:
    include:
      - main

pool:
  vmImage: ubuntu-latest

variables:
  imageRepository: myapp
  containerRegistry: myuniqueacr12345.azurecr.io
  dockerfilePath: Dockerfile
  tag: $(Build.BuildId)

steps:
  - checkout: self

  - script: |
      echo "Building application..."
      echo "Run application build and test commands here."
    displayName: Build and Test Application

  - task: Docker@2
    displayName: Build and Push Docker Image
    inputs:
      command: buildAndPush
      repository: $(imageRepository)
      dockerfile: $(dockerfilePath)
      containerRegistry: my-acr-service-connection
      tags: |
        $(tag)
```

Important:

- Replace the registry and repository values with your actual configuration.
- Create an authorized Docker Registry Service Connection for ACR.
- Add the correct application build and test commands.
- Store pipeline configuration in `azure-pipelines.yml`.

## 8. Kubernetes Deployment Manifest

A Kubernetes Deployment defines how application Pods should run.

Example `deployment.yaml`:

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: myapp
  namespace: production
spec:
  replicas: 2
  selector:
    matchLabels:
      app: myapp
  template:
    metadata:
      labels:
        app: myapp
    spec:
      containers:
        - name: myapp
          image: myuniqueacr12345.azurecr.io/myapp:1
          ports:
            - containerPort: 8080
          resources:
            requests:
              cpu: "100m"
              memory: "128Mi"
            limits:
              cpu: "500m"
              memory: "512Mi"
```

The image tag must match an image that exists in ACR. In production, use an immutable build tag or image digest rather than a generic `latest` tag.

## 9. Kubernetes Service Manifest

A Service exposes an application through a stable network endpoint.

Example `service.yaml`:

```yaml
apiVersion: v1
kind: Service
metadata:
  name: myapp-service
  namespace: production
spec:
  type: ClusterIP
  selector:
    app: myapp
  ports:
    - port: 80
      targetPort: 8080
      protocol: TCP
```

This Service exposes the application internally within the Kubernetes cluster.

An Ingress or Gateway can be configured separately when external HTTP or HTTPS access is required.

## 10. CD Pipeline for Kubernetes Deployment

A CD pipeline deploys the container image to AKS.

Example deployment stage:

```yaml
- stage: Deploy
  displayName: Deploy to AKS
  dependsOn: Build
  condition: succeeded()

  jobs:
    - deployment: DeployToAKS
      displayName: Deploy Application
      environment: production

      strategy:
        runOnce:
          deploy:
            steps:
              - checkout: self

              - task: KubernetesManifest@1
                displayName: Deploy Kubernetes Manifests
                inputs:
                  action: deploy
                  connectionType: azureResourceManager
                  azureSubscriptionConnection: my-azure-service-connection
                  azureResourceGroup: DevOps-Kubernetes-RG
                  kubernetesCluster: my-aks-cluster
                  namespace: production
                  manifests: |
                    $(Build.SourcesDirectory)/deployment.yaml
                    $(Build.SourcesDirectory)/service.yaml
                  containers: |
                    myuniqueacr12345.azurecr.io/myapp:$(Build.BuildId)
```

Important:

- Configure the Azure Resource Manager Service Connection.
- Ensure the pipeline identity has permission to deploy to AKS.
- Ensure AKS can pull images from ACR.
- Create the `production` namespace before deployment.
- Configure production approvals and checks in Azure DevOps Environments.
- This deployment example assumes the Build stage publishes the image using `$(Build.BuildId)`.

## 11. Verify Kubernetes Deployment

Check Pods:

```bash
kubectl get pods -n production
```

Check Deployment:

```bash
kubectl get deployments -n production
```

Check Services:

```bash
kubectl get services -n production
```

Check rollout status:

```bash
kubectl rollout status deployment/myapp -n production
```

Check application logs:

```bash
kubectl logs -l app=myapp -n production
```

## 12. Rollback Kubernetes Deployment

If a new deployment causes problems, you can roll back to the previous revision.

Check rollout history:

```bash
kubectl rollout history deployment/myapp -n production
```

Rollback:

```bash
kubectl rollout undo deployment/myapp -n production
```

Verify rollback:

```bash
kubectl rollout status deployment/myapp -n production
```

For production environments, investigate the failure and follow the organization's change-management process before rollback.

## 13. Security Best Practices

- Use workload identity federation where supported.
- Use least-privilege service connections.
- Never commit credentials or kubeconfig files to Git.
- Scan container images before deployment.
- Use immutable image tags or digests.
- Store sensitive values in Azure Key Vault or an approved secret manager.
- Protect production branches.
- Use approvals and environment checks.
- Restrict pipeline permissions.
- Keep Kubernetes manifests in version control.
- Enable monitoring and audit logging.

## 14. Real-World DevOps Scenario

A company runs a .NET application in AKS.

Developers push code to the main branch.

The automated workflow is:

1. Azure Pipeline detects the code change.
2. Source code is checked out.
3. The .NET application is restored and built.
4. Automated tests are executed.
5. A Docker image is created.
6. The image is scanned for vulnerabilities.
7. The image is pushed to ACR.
8. The deployment pipeline obtains authorized access to AKS.
9. Kubernetes manifests are applied.
10. The application rollout is verified.
11. Monitoring tools track application health.

This workflow reduces manual deployment effort and improves release consistency.

## 15. Interview Questions

**Q1. What is Azure DevOps CI/CD?**

It is an automated process for building, testing, and deploying applications using Azure DevOps services.

**Q2. What is Azure Container Registry?**

ACR is a managed Azure service used to store and manage container images.

**Q3. What is AKS?**

AKS is Microsoft's managed Kubernetes service.

**Q4. What is an Azure DevOps Service Connection?**

It provides authenticated access from Azure DevOps to external services or Azure resources.

**Q5. What is the purpose of a Kubernetes Deployment?**

It manages application Pods and maintains the desired number of replicas.

**Q6. What is the purpose of a Kubernetes Service?**

It provides a stable network endpoint for accessing application Pods.

**Q7. How do you verify an AKS deployment?**

Use commands such as:

```bash
kubectl get pods -n production
kubectl get deployments -n production
kubectl rollout status deployment/myapp -n production
```

**Q8. How do you rollback a Kubernetes deployment?**

Use:

```bash
kubectl rollout undo deployment/myapp -n production
```

**Q9. Why should production pipelines use immutable image tags?**

They make deployments traceable and ensure that a specific image version can be identified and reproduced.

**Q10. How do you secure an Azure DevOps Kubernetes pipeline?**

Use secure service connections, least-privilege permissions, workload identity federation, image scanning, protected environments, and secret management.

## 16. Conclusion

Azure DevOps and Kubernetes provide an effective platform for automated application delivery.

Azure Pipelines automates build and deployment, ACR stores container images, and AKS runs containerized applications.

Understanding this workflow is important for DevOps Engineers working with Azure and Kubernetes in production environments.
