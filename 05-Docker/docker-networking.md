# Docker Networking

## 1. What is Docker Networking?

Docker Networking allows containers to communicate with each other, the host machine, and external networks.

It helps applications running in different containers communicate securely.

## 2. Types of Docker Networks

Docker provides several network drivers:

### Bridge Network
- Default network driver for standalone containers.
- Allows containers on the same bridge network to communicate.
- Commonly used for applications running on a single Docker host.

### Host Network
- Shares the host machine's network namespace.
- Removes network isolation between the container and host.
- Available on supported platforms.

### None Network
- Disables normal network connectivity for a container.
- Provides network isolation.

### Overlay Network
- Connects containers across multiple Docker hosts.
- Commonly used with Docker Swarm.

### Macvlan Network
- Assigns a MAC address to a container.
- Allows containers to appear as physical devices on a network.

## 3. Important Docker Networking Commands

```bash
# List Docker networks
docker network ls

# Inspect a network
docker network inspect bridge

# Create a custom bridge network
docker network create my-network

# Run a container using a network
docker run -d --name app1 --network my-network nginx

# Connect an existing container to a network
docker network connect my-network app2

# Disconnect a container from a network
docker network disconnect my-network app2

# Remove a network
docker network rm my-network

# Remove unused networks
docker network prune
```

## 4. Port Mapping

Port mapping allows external users or applications to access a service running inside a container.

Example:

```bash
docker run -d -p 8080:80 nginx
```

Explanation:

- 8080: Port on the host machine.
- 80: Port inside the container.
- Nginx becomes accessible through the host's port 8080.

## 5. Docker DNS

Containers connected to the same user-defined bridge network can communicate using their container names.

Example:

If a container is named `app1`, another container on the same user-defined network can resolve it using the hostname `app1`.

## 6. Docker Networking in DevOps

Docker Networking is useful for:

- Connecting frontend and backend containers.
- Connecting application containers to databases.
- Building microservices architectures.
- Managing service communication.
- Isolating application networks.

## 7. Docker Networking Interview Questions

**Q1. What is Docker Networking?**

It allows containers to communicate with each other and external networks.

**Q2. What is the default Docker network?**

The default network driver for standalone containers is Bridge.

**Q3. What is Bridge Network?**

It allows containers on the same bridge network to communicate.

**Q4. What is Host Network?**

It allows a container to share the host's network namespace.

**Q5. What is Port Mapping?**

Port mapping connects a host port to a container port.

**Q6. What is Overlay Network?**

It connects containers running across multiple Docker hosts.

## 8. Practical Lab

Practical implementation will be covered later:

- Create a custom bridge network.
- Run two containers.
- Test container-to-container communication.
- Configure port mapping.
- Inspect Docker networks.
