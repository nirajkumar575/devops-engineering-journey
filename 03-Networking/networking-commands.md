
# Linux Networking Commands

## 1. What is Linux Networking?

Linux networking allows servers and computers to communicate with each other over a network or the internet.

DevOps engineers use networking commands to troubleshoot connectivity, check IP addresses, inspect ports, and diagnose DNS problems.

## 2. Important Networking Commands

| Command | Description |
|---|---|
| `ip addr` | Display IP addresses |
| `ip route` | Display routing table |
| `hostname -I` | Display system IP addresses |
| `ping google.com` | Test network connectivity |
| `curl https://example.com` | Test HTTP connectivity |
| `wget https://example.com` | Download files |
| `ss -tuln` | Display listening TCP/UDP ports |
| `ss -tulnp` | Display listening ports and process details (may require sudo) |
| `getent hosts google.com` | Resolve a hostname |
| `traceroute google.com` | Trace network route (if installed) |

## 3. Network Troubleshooting Examples

### Check IP Address

```bash
ip addr
hostname -I
```

### Check Internet Connectivity

```bash
ping -c 4 google.com
```

### Check HTTP Connectivity

```bash
curl -I https://example.com
```

### Check Listening Ports

```bash
ss -tuln
```

### Check DNS Resolution

```bash
getent hosts google.com
```

### Check Routing Table

```bash
ip route
```

## 4. Common Network Protocols

| Protocol | Default Port | Purpose |
|---|---:|---|
| HTTP | 80 | Web communication |
| HTTPS | 443 | Secure web communication |
| SSH | 22 | Remote server access |
| DNS | 53 | Domain name resolution |
| FTP | 21 | File transfer |
| SMTP | 25 | Email transfer |

## 5. DevOps Use Cases

- Troubleshooting server connectivity.
- Checking application ports.
- Diagnosing DNS resolution issues.
- Testing web application endpoints.
- Investigating network routing problems.
- Verifying communication between servers.

## 6. Interview Questions

**Q1. Which command displays IP addresses in Linux?**

`ip addr`

**Q2. Which command tests network connectivity?**

`ping`

**Q3. What is DNS?**

DNS translates domain names into IP addresses.

**Q4. Which command displays listening ports?**

`ss -tuln`

**Q5. What is the default SSH port?**

Port 22.
