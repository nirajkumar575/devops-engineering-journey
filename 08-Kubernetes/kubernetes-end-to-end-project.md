# Kubernetes End-to-End DevOps Project

## 1. Project Overview

### Project Name

End-to-End Kubernetes Deployment using Azure DevOps, ACR, and AKS.

### Objective

The objective of this project is to build and deploy a containerized application to Azure Kubernetes Service using an automated CI/CD pipeline.

The project demonstrates practical DevOps skills including:

- Git and GitHub.
- Docker.
- Azure Container Registry.
- Azure Kubernetes Service.
- Kubernetes Deployments.
- Kubernetes Services.
- ConfigMaps and Secrets.
- Azure DevOps Pipelines.
- Monitoring and Logging.
- Security and Troubleshooting.

## 2. Project Architecture

```text
              Developer
                  |
                  v
              GitHub Repo
                  |
                  v
            Azure DevOps CI
                  |
                  v
          Application Build/Test
                  |
                  v
             Docker Build
                  |
                  v
             Image Scanning
                  |
                  v
                  ACR
                  |
                  v
            Azure DevOps CD
                  |
                  v
                 AKS
                  |
          +-------+-------+
          |               |
          v               v
      Deployment       Service
          |               |
          v               v
       Kubernetes Pods
                  |
                  v
             Application
                  |
                  v
           Users / Clients

        Monitoring and Logging
                  |
                  v
          Azure Monitor / Grafana
```

## 3. Technology Stack

| Technology | Purpose |
|---|---|
| Git | Version control |
| GitHub | Source code repository |
| .NET | Application development |
| Docker | Containerization |
| Azure Container Registry | Container image storage |
| Azure Kubernetes Service | Container orchestration |
| Kubernetes | Application deployment |
| Azure DevOps | CI/CD automation |
| Azure Monitor | Monitoring |
| Grafana | Dashboard visualization |
| Trivy | Container image scanning |

## 4. Project Repository Structure

Create the following repository structure:

```text
kubernetes-end-to-end-project/
│
├── src/
│   └── Application/
│       └── Application.csproj
│
├── Dockerfile
│
├── k8s/
│   ├── namespace.yaml
│   ├── deployment.yaml
│   ├── service.yaml
│   ├── configmap.yaml
│   ├── secret-example.yaml
│   └── hpa.yaml
│
├── azure-pipelines.yml
│
└── README.md
```

## 5. Step 1: Create Application

For this project, use a simple ASP.NET Core application.

The application should:

- Start successfully.
- Return an HTTP response.
- Expose a health endpoint.
- Log application startup information.

Example health endpoint response:

```json
{
  "status": "Healthy",
  "application": "Kubernetes Demo Application"
}
```

The application should expose port 8080 inside the container.

## 6. Step 2: Create Dockerfile

Create a file named `Dockerfile`.

Example for a .NET application:

```dockerfile
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build

WORKDIR /src

COPY src/Application/ ./

RUN dotnet restore

RUN dotnet publish -c Release -o /app/publish

FROM mcr.microsoft.com/dotnet/aspnet:8.0

WORKDIR /app

COPY --from=build /app/publish .

ENV ASPNETCORE_HTTP_PORTS=8080

EXPOSE 8080

ENTRYPOINT ["dotnet", "Application.dll"]
```

Note: This example assumes the project file is named `Application.csproj`. Adjust the Dockerfile if the actual project has a different name or structure.

For production, use supported .NET versions and regularly update base images.

## 7. Step 3: Build Docker Image

Build the image:

```bash
docker build -t kubernetes-demo:v1 .
```

Check images:

```bash
docker images
```

Run the container locally:

```bash
docker run -d -p 8080:8080 \
  --name kubernetes-demo \
  kubernetes-demo:v1
```

Test the application:

```bash
curl http://localhost:8080/health
```

Check container logs:

```bash
docker logs kubernetes-demo
```

## 8. Step 4: Create Azure Resources

Create an Azure Resource Group:

```bash
az group create \
  --name Kubernetes-Project-RG \
  --location centralindia
```

Create Azure Container Registry:

```bash
az acr create \
  --resource-group Kubernetes-Project-RG \
  --name myuniqueacr12345 \
  --sku Basic
```

Create AKS cluster:

```bash
az aks create \
  --resource-group Kubernetes-Project-RG \
  --name kubernetes-demo-aks \
  --node-count 1 \
  --generate-ssh-keys
```

Important: These are learning examples, not production sizing recommendations. AKS nodes, registries, networking, and monitoring can generate charges.

## 9. Step 5: Push Image to ACR

Login to ACR:

```bash
az acr login --name myuniqueacr12345
```

Build and push the image:

```bash
az acr build \
  --registry myuniqueacr12345 \
  --image kubernetes-demo:v1 \
  .
```

The resulting image will be available in ACR.

Example image reference:

```text
myuniqueacr12345.azurecr.io/kubernetes-demo:v1
```

Connect AKS to ACR:

```bash
az aks update \
  --resource-group Kubernetes-Project-RG \
  --name kubernetes-demo-aks \
  --attach-acr myuniqueacr12345
```

The operation requires suitable permissions to create the registry role assignment.

## 10. Step 6: Connect to AKS

Install kubectl if required:

```bash
az aks install-cli
```

Download cluster credentials:

```bash
az aks get-credentials \
  --resource-group Kubernetes-Project-RG \
  --name kubernetes-demo-aks
```

Check nodes:

```bash
kubectl get nodes
```

Check cluster:

```bash
kubectl cluster-info
```

## 11. Step 7: Create Kubernetes Namespace

Create `k8s/namespace.yaml`:

```yaml
apiVersion: v1
kind: Namespace
metadata:
  name: production
```

Apply:

```bash
kubectl apply -f k8s/namespace.yaml
```

Verify:

```bash
kubectl get namespaces
```

## 12. Step 8: Create ConfigMap

Create `k8s/configmap.yaml`:

```yaml
apiVersion: v1
kind: ConfigMap
metadata:
  name: app-config
  namespace: production
data:
  ASPNETCORE_ENVIRONMENT: Production
```

Apply:

```bash
kubectl apply -f k8s/configmap.yaml
```

ConfigMaps store non-sensitive application configuration.

## 13. Step 9: Create Deployment

Create `k8s/deployment.yaml`:

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: kubernetes-demo
  namespace: production
spec:
  replicas: 2
  selector:
    matchLabels:
      app: kubernetes-demo
  template:
    metadata:
      labels:
        app: kubernetes-demo
    spec:
      containers:
        - name: kubernetes-demo
          image: myuniqueacr12345.azurecr.io/kubernetes-demo:v1
          ports:
            - containerPort: 8080
          envFrom:
            - configMapRef:
                name: app-config
          resources:
            requests:
              cpu: 100m
              memory: 128Mi
            limits:
              cpu: 500m
              memory: 512Mi
          readinessProbe:
            httpGet:
              path: /health
              port: 8080
            initialDelaySeconds: 10
            periodSeconds: 10
          livenessProbe:
            httpGet:
              path: /health
              port: 8080
            initialDelaySeconds: 20
            periodSeconds: 20
```

Apply:

```bash
kubectl apply -f k8s/deployment.yaml
```

Verify:

```bash
kubectl get deployments -n production
kubectl get pods -n production
```

Note: The application must actually implement `/health`. In a production application, use an appropriate liveness endpoint that does not fail simply because a downstream dependency is temporarily unavailable.

## 14. Step 10: Create Kubernetes Service

Create `k8s/service.yaml`:

```yaml
apiVersion: v1
kind: Service
metadata:
  name: kubernetes-demo-service
  namespace: production
spec:
  type: LoadBalancer
  selector:
    app: kubernetes-demo
  ports:
    - port: 80
      targetPort: 8080
      protocol: TCP
```

Apply:

```bash
kubectl apply -f k8s/service.yaml
```

Check Service:

```bash
kubectl get services -n production
```

When the external IP is provisioned, test:

```text
http://EXTERNAL_IP/health
```

Note: A LoadBalancer Service may create billable Azure networking resources. For a production application, consider an appropriate Ingress or Gateway architecture.

## 15. Step 11: Create Horizontal Pod Autoscaler

Create `k8s/hpa.yaml`:

```yaml
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata:
  name: kubernetes-demo-hpa
  namespace: production
spec:
  scaleTargetRef:
    apiVersion: apps/v1
    kind: Deployment
    name: kubernetes-demo
  minReplicas: 2
  maxReplicas: 5
  metrics:
    - type: Resource
      resource:
        name: cpu
        target:
          type: Utilization
          averageUtilization: 70
```

Apply:

```bash
kubectl apply -f k8s/hpa.yaml
```

Verify:

```bash
kubectl get hpa -n production
```

HPA requires compatible resource metrics, such as those provided by Metrics Server, and CPU requests must be configured.

## 16. Step 12: Create Azure DevOps CI/CD Pipeline

Create `azure-pipelines.yml`.

Example:

```yaml
trigger:
  branches:
    include:
      - main

pool:
  vmImage: ubuntu-latest

variables:
  imageRepository: kubernetes-demo
  tag: $(Build.BuildId)
  dockerfilePath: Dockerfile

stages:

- stage: Build
  displayName: Build and Push Image

  jobs:
  - job: BuildImage

    steps:
    - checkout: self

    - script: |
        echo "Build and test the .NET application"
        dotnet restore src/Application/Application.csproj
        dotnet build src/Application/Application.csproj --configuration Release
        dotnet test src/Application/Application.csproj --configuration Release
      displayName: Build and Test

    - task: Docker@2
      displayName: Build and Push Docker Image
      inputs:
        command: buildAndPush
        repository: $(imageRepository)
        dockerfile: $(dockerfilePath)
        containerRegistry: my-acr-service-connection
        tags: |
          $(tag)

- stage: Deploy
  displayName: Deploy to AKS
  dependsOn: Build

  jobs:
  - deployment: DeployToAKS
    environment: production

    strategy:
      runOnce:
        deploy:
          steps:
          - checkout: self

          - task: KubernetesManifest@1
            displayName: Deploy Application
            inputs:
              action: deploy
              connectionType: azureResourceManager
              azureSubscriptionConnection: my-azure-service-connection
              azureResourceGroup: Kubernetes-Project-RG
              kubernetesCluster: kubernetes-demo-aks
              namespace: production
              manifests: |
                $(Build.SourcesDirectory)/k8s/deployment.yaml
                $(Build.SourcesDirectory)/k8s/service.yaml
              containers: |
                myuniqueacr12345.azurecr.io/kubernetes-demo:$(Build.BuildId)
```

Pipeline configuration requirements:

- Create an ACR Service Connection.
- Create an Azure Resource Manager Service Connection.
- Give the pipeline identity appropriate AKS permissions.
- Configure AKS image pull permissions.
- Configure production environment approvals.
- Ensure the Docker image tag matches the build ID.
- Add required test and security scanning steps.

Note: The sample test command assumes the project contains runnable tests in the specified project. In a real application, run the actual test project separately. Production pipelines should also include image scanning and deployment verification.

## 17. Step 13: Verify Application Deployment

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
kubectl rollout status deployment/kubernetes-demo -n production
```

Check logs:

```bash
kubectl logs -l app=kubernetes-demo -n production
```

Test the health endpoint:

```bash
curl http://EXTERNAL_IP/health
```

## 18. Step 14: Monitoring and Logging

Monitor the cluster:

```bash
kubectl top nodes
```

Monitor Pods:

```bash
kubectl top pods -n production
```

Check events:

```bash
kubectl get events -n production
```

Useful monitoring tools:

- Azure Monitor.
- Container Insights.
- Prometheus.
- Grafana.
- Loki.

Monitoring should include:

- Pod health.
- Node CPU and memory.
- Application response time.
- Container restart count.
- Application errors.
- Deployment failures.

## 19. Step 15: Security Implementation

Apply the following security practices:

1. Use trusted container images.
2. Scan images for vulnerabilities.
3. Use managed identities.
4. Apply least-privilege RBAC.
5. Use Azure Key Vault for sensitive information.
6. Avoid storing passwords in Git.
7. Configure Network Policies.
8. Run containers as non-root users where possible.
9. Set resource requests and limits.
10. Protect production pipeline environments.

## 20. Step 16: Troubleshooting

### Pod CrashLoopBackOff

```bash
kubectl get pods -n production
kubectl logs POD_NAME -n production --previous
kubectl describe pod POD_NAME -n production
```

### ImagePullBackOff

```bash
kubectl describe pod POD_NAME -n production
```

Verify image name, tag, and registry permissions.

### Service Not Working

```bash
kubectl get services -n production
kubectl get endpointslices -n production
kubectl get pods -n production --show-labels
```

Verify Service selectors, Pod readiness, and networking.

### Deployment Failure

```bash
kubectl rollout status deployment/kubernetes-demo -n production
kubectl describe deployment/kubernetes-demo -n production
```

Identify the root cause before applying a fix.

## 21. Step 17: Rollback Deployment

Check rollout history:

```bash
kubectl rollout history deployment/kubernetes-demo -n production
```

Rollback:

```bash
kubectl rollout undo deployment/kubernetes-demo -n production
```

Verify:

```bash
kubectl rollout status deployment/kubernetes-demo -n production
```

## 22. Step 18: Cleanup Azure Resources

After completing the practice project, delete the resource group if it contains only the resources created for this project.

```bash
az group delete \
  --name Kubernetes-Project-RG \
  --yes \
  --no-wait
```

Verify deletion:

```bash
az group exists --name Kubernetes-Project-RG
```

The command returns `false` after the resource group has been deleted.

Always review the resource group before deleting it. Deletion is irreversible for resources that are not recoverable.

## 23. Project Deliverables

After completing the project, the repository should contain:

- Application source code.
- Dockerfile.
- Kubernetes YAML manifests.
- Azure DevOps pipeline YAML.
- Deployment documentation.
- Monitoring configuration or screenshots.
- Troubleshooting documentation.
- Project architecture diagram.

## 24. Resume Project Description

You can describe the project on your resume after completing and validating it.

**Project: End-to-End Kubernetes Deployment on Azure**

- Containerized a .NET application using Docker.
- Built and pushed container images to Azure Container Registry.
- Deployed application workloads to Azure Kubernetes Service.
- Configured Kubernetes Deployments, Services, ConfigMaps, and HPA.
- Automated application build and deployment using Azure DevOps Pipelines.
- Implemented monitoring, logging, and troubleshooting practices.
- Applied container security and Kubernetes deployment best practices.

Only list technologies and activities that you have actually implemented and tested.

## 25. Interview Questions

**Q1. What is the purpose of this project?**

To demonstrate an end-to-end DevOps workflow using Docker, ACR, AKS, Kubernetes, and Azure DevOps.

**Q2. Why do we use Docker?**

Docker packages an application and its dependencies into a portable container image.

**Q3. What is the role of ACR?**

ACR stores container images so AKS can pull and run them.

**Q4. What is the role of AKS?**

AKS manages the orchestration of containerized workloads using Kubernetes.

**Q5. What is the purpose of a Kubernetes Deployment?**

It manages Pods and maintains the desired number of application replicas.

**Q6. What is the purpose of a Kubernetes Service?**

It provides a stable network endpoint for accessing Pods.

**Q7. What is HPA?**

HPA automatically adjusts the number of Pod replicas based on configured metrics.

**Q8. What is the role of Azure DevOps?**

Azure DevOps automates the build, testing, and deployment process.

**Q9. How do you troubleshoot a failed deployment?**

Check Pod status, events, logs, Deployment conditions, and rollout status.

**Q10. How do you secure the deployment pipeline?**

Use secure service connections, least-privilege permissions, secret management, image scanning, and production approvals.

## 26. Conclusion

This end-to-end project demonstrates how DevOps Engineers automate application delivery using Docker, Kubernetes, Azure Container Registry, Azure Kubernetes Service, and Azure DevOps.

It combines containerization, orchestration, CI/CD, monitoring, security, and troubleshooting into a practical cloud DevOps workflow.

Completing and documenting this project provides valuable practical experience for Azure DevOps and Kubernetes Engineer roles.
