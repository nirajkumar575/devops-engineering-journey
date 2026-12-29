# Docker Volumes and Bind Mounts

## 1. What is Docker Storage?

Docker containers are designed to be replaceable and temporary.

By default, data written inside a container's writable layer is tied to that container. If the container is removed, that data is lost.

Docker provides storage mechanisms to persist data beyond a container's lifecycle.

The main storage options are:

- Volumes
- Bind mounts
- tmpfs mounts

## 2. What is a Docker Volume?

A Docker volume is a storage location managed by Docker.

Volumes are useful for storing data that must remain available even when containers are removed or recreated.

Common use cases:

- Database storage.
- Application uploads.
- Persistent application data.
- Shared data between containers.

## 3. Create a Docker Volume

Create a volume:

```bash
docker volume create app-data
```

List volumes:

```bash
docker volume ls
```

Inspect a volume:

```bash
docker volume inspect app-data
```

Remove a volume:

```bash
docker volume rm app-data
```

A volume cannot normally be removed while it is being used by a container.

## 4. Use a Volume with a Container

Run an Nginx container with a volume:

```bash
docker run -d \
  --name web-server \
  -p 8080:80 \
  --mount source=app-data,target=/usr/share/nginx/html \
  nginx
```

Explanation:

- `source=app-data`: Name of the Docker volume.
- `target=/usr/share/nginx/html`: Mount location inside the container.
- `-p 8080:80`: Maps host port 8080 to container port 80.

The volume stores data independently of the container.

## 5. What is a Bind Mount?

A bind mount connects a specific directory or file on the host machine to a location inside a container.

Example:

```bash
docker run -d \
  --name web-server \
  -p 8080:80 \
  --mount type=bind,source=/home/user/website,target=/usr/share/nginx/html \
  nginx
```

Here:

- `source`: Directory on the host machine.
- `target`: Directory inside the container.

Changes made to the mounted directory are visible through the mount.

The host directory must exist and be accessible to Docker.

## 6. Docker Volume vs Bind Mount

| Docker Volume | Bind Mount |
|---|---|
| Managed by Docker | Managed through a host filesystem path |
| Uses Docker-managed storage | Uses a specific host directory or file |
| Good for persistent application data | Good for source code and host-file access |
| Easier to manage through Docker commands | Depends on host directory structure |
| Can be shared by multiple containers | Can also be shared by multiple containers |

## 7. What is a tmpfs Mount?

A tmpfs mount stores data in memory instead of persistent disk storage.

Example:

```bash
docker run -d \
  --name temporary-container \
  --mount type=tmpfs,target=/app/temp \
  nginx
```

Important points:

- Data is temporary.
- Data is not persisted after the container stops or the host restarts.
- Useful for temporary files and sensitive data that should not be written to persistent storage.
- Availability and behavior depend on the Docker platform.

## 8. Read-Only Mounts

A mount can be configured as read-only to prevent the container from modifying the mounted data.

Example:

```bash
docker run -d \
  --name readonly-web \
  --mount type=volume,source=app-data,target=/usr/share/nginx/html,readonly \
  nginx
```

This helps protect mounted content from accidental modification by the container.

## 9. Share a Volume Between Containers

Multiple containers can use the same Docker volume.

Example:

```bash
docker run -d \
  --name app-one \
  --mount source=shared-data,target=/data \
  nginx
```

```bash
docker run -d \
  --name app-two \
  --mount source=shared-data,target=/data \
  nginx
```

Both containers use the same volume.

Important: Applications sharing a volume must handle concurrent access safely. A shared volume does not automatically prevent data conflicts.

## 10. Volume Backup and Restore

Docker volumes should be backed up when they contain important data.

Example backup command:

```bash
docker run --rm \
  --mount source=app-data,target=/data,readonly \
  --mount type=bind,source=/backup,target=/backup \
  ubuntu \
  tar -czf /backup/app-data-backup.tar.gz -C /data .
```

Example restore command:

```bash
docker run --rm \
  --mount source=app-data,target=/data \
  --mount type=bind,source=/backup,target=/backup,readonly \
  ubuntu \
  tar -xzf /backup/app-data-backup.tar.gz -C /data
```

These examples assume that `/backup` exists on the Docker host and is accessible to Docker.

For database volumes, use database-aware backup procedures when appropriate. A filesystem archive of a live database volume may not be a consistent backup.

## 11. Important Docker Storage Commands

```bash
# Create a volume
docker volume create app-data

# List volumes
docker volume ls

# Inspect a volume
docker volume inspect app-data

# Remove a volume
docker volume rm app-data

# Remove unused volumes
docker volume prune

# Show container mount information
docker inspect web-server
```

Warning: `docker volume prune` can permanently delete unused volumes and their data. Review the impact before running it.

## 12. Docker Storage Best Practices

1. Use volumes for persistent application data.
2. Use bind mounts when direct host-file access is required.
3. Use read-only mounts when containers do not need write access.
4. Back up important volumes regularly.
5. Test backup restoration.
6. Avoid storing important data only in a container's writable layer.
7. Monitor disk usage.
8. Protect database files and application uploads.
9. Use appropriate filesystem permissions.
10. Never delete production volumes without verifying their purpose.

## 13. Common Docker Storage Problems

| Problem | Possible Solution |
|---|---|
| Volume not found | Check the volume name using `docker volume ls`. |
| Permission denied | Review host and container permissions. |
| Data missing after container removal | Verify that the correct volume was mounted. |
| Bind mount path does not exist | Check and create the host directory. |
| Disk usage is high | Inspect volumes and unused Docker data carefully. |
| Database backup is inconsistent | Use database-aware backup procedures. |

## 14. Docker Volumes Interview Questions

**Q1. What is a Docker volume?**

A Docker volume is Docker-managed storage used to persist data beyond a container's lifecycle.

**Q2. Why are Docker volumes important?**

They allow important data to remain available even when containers are removed or recreated.

**Q3. What is a bind mount?**

A bind mount connects a specific host file or directory to a location inside a container.

**Q4. What is the difference between a volume and a bind mount?**

Volumes are managed by Docker, while bind mounts use specific host filesystem paths.

**Q5. What is a tmpfs mount?**

A tmpfs mount stores temporary data in memory rather than persistent disk storage.

**Q6. Can multiple containers share one volume?**

Yes. Multiple containers can mount the same volume, but applications must handle concurrent access safely.

**Q7. Does removing a container delete its named volume?**

Normally, removing a container does not remove its named volumes.

**Q8. What is the purpose of a read-only mount?**

It prevents the container from modifying the mounted data.

**Q9. How do you list Docker volumes?**

Use `docker volume ls`.

**Q10. How do you inspect a Docker volume?**

Use `docker volume inspect VOLUME_NAME`.

## 15. Practical Lab Roadmap

Practical implementation will be covered later:

- Create a Docker volume.
- Mount a volume in a container.
- Verify persistent data.
- Remove and recreate a container.
- Use bind mounts.
- Configure read-only mounts.
- Share a volume between containers.
- Back up and restore volume data.
- Understand database persistence.

## 16. Important DevOps Note

Persistent storage is critical for databases, application uploads, and production workloads.

Containers can be recreated, but important application data must be protected through persistent storage, backups, and tested recovery procedures.
