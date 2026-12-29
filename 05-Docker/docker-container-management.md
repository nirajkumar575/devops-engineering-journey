# Docker Container Management

## 1. What is Container Management?

Docker Container Management means creating, starting, stopping, monitoring, inspecting, and removing containers.

In DevOps, container management helps maintain application availability and troubleshoot deployment issues.

## 2. Container Lifecycle

A typical Docker container lifecycle includes:

1. Create a container.
2. Start the container.
3. Run the application.
4. Stop the container.
5. Restart the container when required.
6. Remove the container when it is no longer needed.

## 3. Create and Run Containers

Run a container:

```bash
docker run nginx
```

Run a container in detached mode:

```bash
docker run -d --name web-server nginx
```

Explanation:

- `docker run`: Creates and starts a container.
- `-d`: Runs the container in the background.
- `--name`: Assigns a container name.
- `nginx`: Specifies the image.

Run a container with port mapping:

```bash
docker run -d --name web-server -p 8080:80 nginx
```

Port mapping:

- `8080`: Host machine port.
- `80`: Container port.

## 4. List Containers

Show running containers:

```bash
docker ps
```

Show all containers:

```bash
docker ps -a
```

Show only container IDs:

```bash
docker ps -q
```

## 5. Start, Stop and Restart Containers

Start a stopped container:

```bash
docker start web-server
```

Stop a running container:

```bash
docker stop web-server
```

Restart a container:

```bash
docker restart web-server
```

Forcefully terminate a container:

```bash
docker kill web-server
```

Note: Prefer `docker stop` for normal shutdown. `docker kill` sends an immediate termination signal.

## 6. Execute Commands Inside Containers

Open an interactive shell:

```bash
docker exec -it web-server bash
```

For images that do not contain Bash, try:

```bash
docker exec -it web-server sh
```

Run a command without opening an interactive shell:

```bash
docker exec web-server nginx -v
```

## 7. View Container Logs

Display container logs:

```bash
docker logs web-server
```

Follow logs continuously:

```bash
docker logs -f web-server
```

Show the last 100 lines:

```bash
docker logs --tail 100 web-server
```

Show timestamps:

```bash
docker logs -t web-server
```

Logs are useful for troubleshooting application startup failures and runtime errors.

## 8. Inspect Container Details

Inspect container configuration:

```bash
docker inspect web-server
```

Display container IP address:

```bash
docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' web-server
```

Display container state:

```bash
docker inspect -f '{{.State.Status}}' web-server
```

## 9. Monitor Container Resources

Display live resource usage:

```bash
docker stats
```

Display resource usage for one container:

```bash
docker stats web-server
```

Display container processes:

```bash
docker top web-server
```

Docker stats helps monitor:

- CPU usage.
- Memory usage.
- Network input and output.
- Block input and output.
- Process count.

## 10. Container Resource Limits

Docker supports resource limits to prevent one container from consuming excessive host resources.

Example:

```bash
docker run -d \
  --name limited-container \
  --memory="256m" \
  --cpus="0.5" \
  nginx
```

Explanation:

- `--memory="256m"`: Limits memory to approximately 256 MB.
- `--cpus="0.5"`: Limits CPU usage to half a CPU's capacity.

Choose limits based on application requirements and available host resources.

## 11. Container Restart Policies

Restart policies define what Docker should do when a container exits.

| Policy | Description |
|---|---|
| `no` | Do not automatically restart. |
| `always` | Always restart the container when it stops, subject to Docker daemon behavior. |
| `unless-stopped` | Restart unless the container was explicitly stopped. |
| `on-failure` | Restart when the container exits with a non-zero status. |

Example:

```bash
docker run -d \
  --name web-server \
  --restart unless-stopped \
  nginx
```

Update an existing container's restart policy:

```bash
docker update --restart unless-stopped web-server
```

## 12. Container Health Checks

A health check helps Docker determine whether an application inside a container is healthy.

Example:

```bash
docker run -d \
  --name web-server \
  --health-cmd="curl -f http://localhost/ || exit 1" \
  --health-interval=30s \
  --health-timeout=5s \
  --health-retries=3 \
  nginx
```

Check container health status:

```bash
docker inspect -f '{{.State.Health.Status}}' web-server
```

Important:
- The health-check command must exist inside the image.
- A health check reports application health.
- It does not automatically restart an unhealthy container.

## 13. Remove Containers

Remove a stopped container:

```bash
docker rm web-server
```

Force-remove a container:

```bash
docker rm -f web-server
```

Remove all stopped containers:

```bash
docker container prune
```

Warning: Prune commands permanently remove selected Docker resources. Review the command's impact before running it.

## 14. Common Container Management Commands

| Command | Purpose |
|---|---|
| `docker run` | Create and start a container. |
| `docker create` | Create a container without starting it. |
| `docker start` | Start a stopped container. |
| `docker stop` | Gracefully stop a container. |
| `docker restart` | Restart a container. |
| `docker kill` | Forcefully terminate a container. |
| `docker ps` | List running containers. |
| `docker ps -a` | List all containers. |
| `docker exec` | Execute a command inside a running container. |
| `docker logs` | View container logs. |
| `docker inspect` | View detailed container information. |
| `docker stats` | Monitor resource usage. |
| `docker rm` | Remove a container. |

## 15. Container Troubleshooting

| Problem | Possible Solution |
|---|---|
| Container exits immediately | Check logs and the container's startup command. |
| Application is not accessible | Verify port mapping and application listening address. |
| Container keeps restarting | Inspect logs, exit status, and restart policy. |
| High memory usage | Check `docker stats` and review memory requirements. |
| Application is unhealthy | Inspect health-check logs and application dependencies. |
| Container cannot start | Inspect container configuration and Docker daemon logs. |

## 16. Docker Container Management Interview Questions

**Q1. What is the difference between docker run and docker start?**

`docker run` creates and starts a new container. `docker start` starts an existing stopped container.

**Q2. What is the difference between docker stop and docker kill?**

`docker stop` attempts a graceful shutdown. `docker kill` sends an immediate termination signal by default.

**Q3. How do you check running containers?**

Use `docker ps`.

**Q4. How do you check all containers?**

Use `docker ps -a`.

**Q5. How do you check container logs?**

Use `docker logs CONTAINER_NAME`.

**Q6. What is docker exec?**

It executes commands inside a running container.

**Q7. How do you monitor container resource usage?**

Use `docker stats`.

**Q8. What is a Docker restart policy?**

It defines whether Docker should automatically restart a container after it exits.

**Q9. What is a Docker health check?**

It checks whether an application inside a container is functioning as expected.

**Q10. Does an unhealthy container automatically restart?**

No. An unhealthy status alone does not trigger an automatic restart.

## 17. Practical Lab Roadmap

Practical implementation will be covered later:

- Run an Nginx container.
- List running and stopped containers.
- Start, stop, and restart containers.
- Execute commands inside a container.
- Read container logs.
- Inspect container configuration.
- Monitor CPU and memory usage.
- Configure restart policies.
- Configure health checks.
- Remove containers safely.

## 18. Important DevOps Note

Container management is an important responsibility in DevOps and production support.

Always check logs, application health, resource usage, and container status when troubleshooting a deployment.

Avoid removing production containers or resources without understanding their impact.
