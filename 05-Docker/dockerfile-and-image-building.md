# Dockerfile and Image Building

## 1. What is a Dockerfile?

A Dockerfile is a text file containing step-by-step instructions used to build a Docker image.

It defines:
- Base operating system or runtime image.
- Application working directory.
- Required dependencies.
- Application files.
- Build instructions.
- Startup command.

The standard filename is:

```text
Dockerfile
```

## 2. Important Dockerfile Instructions

| Instruction | Purpose |
|---|---|
| `FROM` | Defines the base image. |
| `WORKDIR` | Sets the working directory. |
| `COPY` | Copies files from the build context. |
| `ADD` | Copies files and supports additional features such as archive extraction. |
| `RUN` | Executes commands while building the image. |
| `ENV` | Sets environment variables. |
| `ARG` | Defines build-time variables. |
| `EXPOSE` | Documents the port the application listens on. |
| `USER` | Sets the user for subsequent instructions and runtime. |
| `ENTRYPOINT` | Defines the main executable. |
| `CMD` | Provides default command or arguments. |

## 3. Basic Dockerfile Example

```dockerfile
FROM ubuntu:22.04

WORKDIR /app

COPY . .

CMD ["bash"]
```

Explanation:

- `FROM`: Uses Ubuntu 22.04 as the base image.
- `WORKDIR`: Sets `/app` as the working directory.
- `COPY`: Copies files into the image.
- `CMD`: Starts Bash when the container runs.

## 4. Docker Build Context

The build context is the set of files and directories Docker can access during an image build.

Example:

```bash
docker build -t myapp:1.0 .
```

Here:
- `docker build`: Builds an image.
- `-t`: Assigns a name and tag.
- `myapp:1.0`: Image name and version.
- `.`: Current directory is the build context.

Only files inside the build context can normally be referenced by `COPY` and `ADD`.

## 5. Build a Docker Image

Basic command:

```bash
docker build -t myapp:1.0 .
```

List images:

```bash
docker images
```

Run the image:

```bash
docker run --name myapp-container myapp:1.0
```

## 6. Docker Image Layers

Docker images are built in layers.

Many Dockerfile instructions create filesystem layers. Docker can reuse unchanged build layers from its cache.

Benefits:
- Faster builds.
- Better build efficiency.
- Reuse of existing layers.
- Smaller rebuild workloads when instructions are arranged carefully.

A good practice is to copy dependency definition files before frequently changing source files.

## 7. What is .dockerignore?

`.dockerignore` is a file used to exclude unnecessary files from the Docker build context.

Example:

```text
.git
.gitignore
.vscode
bin/
obj/
node_modules/
.env
*.log
```

Benefits:
- Reduces build context size.
- Improves build performance.
- Prevents unnecessary files from entering the build context.

Never copy secrets into an image. Excluding `.env` is useful, but production secrets should be supplied through a secure runtime secret-management mechanism.

## 8. Multi-Stage Docker Build

Multi-stage builds use multiple `FROM` instructions to separate building an application from running it.

Benefits:
- Smaller final images.
- Build tools are not required in the final runtime image.
- Better separation of build and runtime dependencies.

### Example: ASP.NET Core .NET 8 Application

```dockerfile
# Build stage
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build

WORKDIR /src

COPY . .

RUN dotnet publish -c Release -o /app/publish

# Runtime stage
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS final

WORKDIR /app

COPY --from=build /app/publish .

EXPOSE 8080

ENTRYPOINT ["dotnet", "YourApp.dll"]
```

Replace `YourApp.dll` with the actual published application DLL name.

This example assumes the project can be published from the build context root. For a solution containing multiple projects, copy the relevant project files and restore dependencies before publishing.

## 9. Dockerfile Best Practices

1. Use trusted and maintained base images.
2. Prefer multi-stage builds.
3. Use `.dockerignore`.
4. Avoid running applications as root when possible.
5. Do not store passwords or API keys in Dockerfiles.
6. Use specific image tags instead of relying on `latest` for reproducible builds.
7. Keep images as small as practical.
8. Combine related commands carefully to reduce unnecessary layers.
9. Rebuild images when base images or dependencies need security updates.
10. Scan images for known vulnerabilities.

## 10. Common Docker Build Commands

```bash
# Build an image
docker build -t myapp:1.0 .

# Build without using cache
docker build --no-cache -t myapp:1.0 .

# List images
docker images

# Inspect image details
docker image inspect myapp:1.0

# View image history
docker history myapp:1.0

# Tag an image
docker tag myapp:1.0 username/myapp:1.0

# Remove an image
docker rmi myapp:1.0
```

## 11. Common Docker Build Problems

| Problem | Possible Solution |
|---|---|
| Dockerfile not found | Check the build context and Dockerfile path. |
| COPY failed | Verify that the source file exists inside the build context. |
| Package restore failed | Check project files and package sources. |
| Image build is slow | Review layer caching and build context size. |
| Image is too large | Use multi-stage builds and smaller runtime images. |
| Application DLL not found | Verify the published DLL name and copy path. |

## 12. Dockerfile Interview Questions

**Q1. What is a Dockerfile?**

A Dockerfile is a text file containing instructions to build a Docker image.

**Q2. What is the purpose of FROM?**

`FROM` specifies the base image used to build a Docker image.

**Q3. What is the difference between RUN and CMD?**

`RUN` executes commands during image building, while `CMD` provides the default command or arguments when a container starts.

**Q4. What is the difference between COPY and ADD?**

`COPY` copies files and directories. `ADD` supports additional features, including local archive extraction and certain remote-source capabilities. Prefer `COPY` when its functionality is sufficient.

**Q5. What is a multi-stage build?**

A multi-stage build uses multiple build stages to separate compilation and packaging from the final runtime image.

**Q6. What is .dockerignore?**

It excludes specified files and directories from the Docker build context.

**Q7. What is Docker image caching?**

Docker reuses eligible results from previous build steps to reduce build time.

**Q8. What is the difference between ARG and ENV?**

`ARG` is a build-time variable. `ENV` sets an environment variable that can be available in the image and containers created from it.

## 13. Practical Lab Roadmap

Practical implementation will be covered later:

- Create a Dockerfile.
- Build a custom Ubuntu image.
- Understand Docker image layers.
- Create a `.dockerignore` file.
- Build a .NET application image.
- Use multi-stage Docker builds.
- Inspect image size and history.
- Run the application container.

## 14. Important Note

Docker image building requires a working Docker Engine.

If local hardware or virtualization limitations prevent Docker installation, use a suitable browser-based container lab later. Check its availability and free-tier limits before use.

For Azure Container Registry or other paid cloud resources, check pricing and delete unused resources after completing the lab.
