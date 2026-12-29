# Docker Image Building and Dockerfile Instructions

## 1. What is Docker Image Building?

Docker Image Building is the process of creating a Docker Image using instructions defined in a Dockerfile.

A Docker Image contains the application code, runtime, dependencies, and configuration needed to run an application.

## 2. What is a Dockerfile?

A Dockerfile is a text file containing step-by-step instructions to build a Docker Image.

The default filename is `Dockerfile`, without any file extension.

## 3. Important Dockerfile Instructions

| Instruction | Purpose |
|---|---|
| FROM | Defines the base image |
| WORKDIR | Sets the working directory |
| COPY | Copies files into the image |
| ADD | Copies files and can extract supported archives or fetch URLs |
| RUN | Executes commands during image building |
| CMD | Defines the default command |
| ENTRYPOINT | Defines the main executable |
| EXPOSE | Documents the port used by the application |
| ENV | Sets environment variables |
| ARG | Defines build-time variables |
| USER | Sets the user for subsequent instructions |
| LABEL | Adds image metadata |

## 4. Example Dockerfile

```dockerfile
FROM ubuntu:22.04

WORKDIR /app

COPY . .

RUN apt-get update && apt-get install -y curl

CMD ["bash"]
```

## 5. Build a Docker Image

```bash
# Build an image from the current directory
docker build -t myapp:1.0 .

# List Docker images
docker images

# Run the image as a container
docker run -it myapp:1.0
```

## 6. Docker Image Tags

Tags help identify different versions of Docker Images.

Examples:

- myapp:1.0
- myapp:1.1
- myapp:latest
- myapp:production

## 7. Docker Image Layers

Docker Images consist of multiple layers.

Each applicable Dockerfile instruction creates a layer or contributes to image configuration.

Benefits:

- Layer caching.
- Faster rebuilds.
- Efficient image storage.
- Reuse of common layers.

## 8. Dockerfile Best Practices

- Use small and trusted base images.
- Use specific image tags instead of relying on `latest`.
- Add a `.dockerignore` file.
- Avoid storing passwords and secrets in images.
- Use multi-stage builds for compiled applications.
- Run applications as non-root users where practical.
- Keep images updated.

## 9. Multi-Stage Docker Build

Multi-stage builds help reduce the size of production images by separating the build environment from the runtime environment.

Example for a .NET 8 application:

```dockerfile
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build

WORKDIR /src

COPY . .

RUN dotnet publish -c Release -o /app/publish

FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS final

WORKDIR /app

COPY --from=build /app/publish .

ENTRYPOINT ["dotnet", "MyApp.dll"]
```

**Note:** Replace `MyApp.dll` with the actual published application DLL name.

## 10. Dockerfile Interview Questions

**Q1. What is a Dockerfile?**

A Dockerfile contains instructions used to build a Docker Image.

**Q2. What is the difference between CMD and ENTRYPOINT?**

CMD provides default command or arguments. ENTRYPOINT defines the executable that runs when the container starts.

**Q3. What is the FROM instruction?**

FROM specifies the base image.

**Q4. What is a Docker Image Layer?**

A layer is a reusable part of a Docker Image created during the build process.

**Q5. What is a Multi-Stage Build?**

It uses multiple build stages to separate compilation dependencies from the final runtime image.

**Q6. What is .dockerignore?**

It specifies files and directories that should be excluded from the Docker build context.

## 11. Practical Lab

Practical implementation will be covered later:

- Create a Dockerfile.
- Build a custom Docker Image.
- Run a container.
- Create a .dockerignore file.
- Practice Docker Image tagging.
- Build a .NET application using multi-stage Docker builds.
