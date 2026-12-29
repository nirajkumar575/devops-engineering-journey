
# DNS, HTTP, HTTPS and SSH

## 1. DNS (Domain Name System)

DNS translates human-readable domain names into IP addresses.

Example:
- Domain: `google.com`
- Purpose: Resolve domain names into IP addresses.
- Default port: 53 (UDP/TCP)

Commands:

```bash
nslookup google.com
getent hosts google.com
dig google.com
```

## 2. HTTP (Hypertext Transfer Protocol)

HTTP is a communication protocol used between web clients and servers.

- Default port: 80
- Used for web communication.
- Does not provide encryption by itself.

Command:

```bash
curl -I http://example.com
```

## 3. HTTPS (HTTP Secure)

HTTPS uses TLS encryption to secure communication between clients and web servers.

- Default port: 443
- Protects data during transmission.
- Uses TLS certificates.

Command:

```bash
curl -I https://example.com
```

## 4. SSH (Secure Shell)

SSH is a secure protocol used to access remote Linux servers.

- Default port: 22
- Supports password and SSH key authentication.
- Commonly used for server administration.

Commands:

```bash
ssh username@server-ip
ssh-keygen -t ed25519
ssh -i ~/.ssh/id_ed25519 username@server-ip
```

## 5. Important Differences

| Protocol | Default Port | Purpose |
|---|---:|---|
| DNS | 53 | Domain resolution |
| HTTP | 80 | Web communication |
| HTTPS | 443 | Secure web communication |
| SSH | 22 | Secure remote access |

## 6. DevOps Use Cases

- DNS troubleshooting.
- Checking website availability.
- Testing HTTP and HTTPS endpoints.
- Securely accessing cloud virtual machines.
- Managing remote Linux servers.

## 7. Interview Questions

**Q1. What is DNS?**

DNS translates domain names into IP addresses.

**Q2. Difference between HTTP and HTTPS?**

HTTPS uses TLS encryption to secure communication.

**Q3. What is SSH?**

SSH is a secure protocol for remote server access.

**Q4. What is the default SSH port?**

Port 22.

**Q5. What is the default HTTPS port?**

Port 443.
