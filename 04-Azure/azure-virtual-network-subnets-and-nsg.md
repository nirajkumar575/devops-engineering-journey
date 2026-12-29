# Azure Virtual Network, Subnets and Network Security Groups

## 1. What Is Azure Virtual Network?

Azure Virtual Network (VNet) is a networking service that provides private network communication for Azure resources.

It allows Azure resources to communicate securely with each other, the internet, and on-premises networks through supported networking configurations.

Examples:

- Virtual Machines
- Azure Kubernetes Service
- Private Endpoints
- Application workloads
- Database resources

## 2. Why Is Azure VNet Important?

Azure VNet helps organizations:

- Create isolated cloud networks.
- Connect Azure resources securely.
- Divide networks into subnets.
- Control network traffic.
- Connect cloud and on-premises environments.
- Build secure application architectures.

## 3. What Is an IP Address?

An IP address identifies a device or network interface on an IP network.

There are two common types:

### Private IP Address

Used for communication within private networks.

Examples:

- 10.0.0.4
- 172.16.0.10
- 192.168.1.5

### Public IP Address

Used for communication over the internet.

Azure resources may use public IP addresses when external connectivity is required and configured.

## 4. What Is a CIDR Range?

CIDR stands for Classless Inter-Domain Routing.

It represents an IP network range using an IP address and prefix length.

Example:

```text
10.0.0.0/16
```

This network contains 65,536 total IPv4 addresses.

Another example:

```text
10.0.1.0/24
```

This network contains 256 total IPv4 addresses.

Azure reserves five IP addresses in each subnet, so not all addresses are available for resource assignment.

## 5. What Is an Azure Subnet?

A subnet is a smaller network range created inside a Virtual Network.

Subnets help divide workloads into logical network segments.

Example:

```text
Azure Virtual Network
10.0.0.0/16
       |
  +----+----+
  |         |
  v         v
Subnet 1  Subnet 2
10.0.1.0/24  10.0.2.0/24
  |         |
  v         v
Web VM    Database VM
```

Example subnet design:

| Subnet | Purpose | CIDR |
|---|---|---|
| WebSubnet | Web workloads | 10.0.1.0/24 |
| AppSubnet | Application workloads | 10.0.2.0/24 |
| DBSubnet | Database workloads | 10.0.3.0/24 |

These are example network ranges.

## 6. What Is Network Security Group (NSG)?

A Network Security Group is used to filter network traffic to and from Azure resources in supported network configurations.

It contains security rules that allow or deny traffic.

NSG rules can control:

- Source IP address
- Destination IP address
- Source port
- Destination port
- Protocol
- Traffic direction
- Priority
- Allow or deny action

## 7. Inbound and Outbound Rules

### Inbound Rules

Control traffic entering a protected resource or subnet.

Example:

Allow HTTPS traffic on port 443.

### Outbound Rules

Control traffic leaving a protected resource or subnet.

Example:

Allow required outbound application communication.

## 8. Common Network Ports

| Port | Protocol | Purpose |
|---|---|---|
| 22 | TCP | SSH |
| 80 | TCP | HTTP |
| 443 | TCP | HTTPS |
| 3389 | TCP | Remote Desktop |
| 1433 | TCP | Microsoft SQL Server |
| 53 | TCP/UDP | DNS |

Only open ports required by the application.

## 9. NSG Rule Example

Suppose a Linux web server needs to accept HTTPS traffic.

Example inbound rule:

| Setting | Value |
|---|---|
| Source | Internet or approved source |
| Destination Port | 443 |
| Protocol | TCP |
| Action | Allow |
| Priority | 100 |
| Direction | Inbound |

For SSH access, prefer a restricted source IP range rather than allowing access from the entire internet.

## 10. Azure VNet Architecture Example

```text
                  Internet
                     |
                     v
                Public Access
                     |
                     v
              Web Application
                     |
              Azure Virtual Network
                 10.0.0.0/16
                     |
          +----------+----------+
          |                     |
          v                     v
      WebSubnet             AppSubnet
      10.0.1.0/24           10.0.2.0/24
          |                     |
          v                     v
       Web VM               App Server
                                |
                                v
                            DB Subnet
                           10.0.3.0/24
                                |
                                v
                           Database
```

This is a conceptual architecture. Actual database networking depends on the selected Azure database service and its networking configuration.

## 11. Azure CLI: Create a Virtual Network

Example:

```bash
az network vnet create \
  --resource-group DevOps-Practice-RG \
  --name DevOpsVNet \
  --address-prefix 10.0.0.0/16 \
  --subnet-name WebSubnet \
  --subnet-prefix 10.0.1.0/24
```

This creates a VNet with one subnet.

## 12. Azure CLI: Create Another Subnet

```bash
az network vnet subnet create \
  --resource-group DevOps-Practice-RG \
  --vnet-name DevOpsVNet \
  --name AppSubnet \
  --address-prefix 10.0.2.0/24
```

## 13. Azure CLI: Create an NSG

```bash
az network nsg create \
  --resource-group DevOps-Practice-RG \
  --name DevOpsNSG \
  --location centralindia
```

## 14. Azure CLI: Create an HTTPS Rule

```bash
az network nsg rule create \
  --resource-group DevOps-Practice-RG \
  --nsg-name DevOpsNSG \
  --name AllowHTTPS \
  --priority 100 \
  --direction Inbound \
  --access Allow \
  --protocol Tcp \
  --destination-port-ranges 443 \
  --source-address-prefixes Internet
```

For production environments, use an appropriately restricted source range and review all existing NSG rules.

## 15. VNet Peering

VNet Peering connects two Azure Virtual Networks using Microsoft's network infrastructure.

It allows resources in connected VNets to communicate using private IP addresses, subject to routing and security rules.

Example:

```text
VNet-A                  VNet-B
10.0.0.0/16             10.1.0.0/16
   |                       |
   +------ Peering --------+
```

VNet peering does not automatically make every service reachable; routing, NSGs, and service configuration still matter.

## 16. Best Practices

- Plan IP address ranges carefully.
- Use separate subnets for different workloads.
- Apply least-privilege network rules.
- Restrict SSH and RDP access.
- Avoid unnecessary public IP addresses.
- Use private connectivity where appropriate.
- Review NSG rules regularly.
- Avoid overlapping CIDR ranges when connecting networks.
- Document network architecture.

## 17. Common Interview Questions

**Q1. What is Azure VNet?**

Azure VNet is a private networking service used to connect Azure resources securely.

**Q2. What is a subnet?**

A subnet is a smaller network range inside a Virtual Network.

**Q3. What is an NSG?**

A Network Security Group filters inbound and outbound network traffic using security rules.

**Q4. What is the difference between inbound and outbound rules?**

Inbound rules control incoming traffic, while outbound rules control outgoing traffic.

**Q5. What is CIDR?**

CIDR represents IP network ranges using an address and prefix length.

**Q6. What is VNet Peering?**

It connects two Azure Virtual Networks so that resources can communicate over private IP addresses.

**Q7. Which port is used by SSH?**

TCP port 22.

**Q8. Which port is used by HTTPS?**

TCP port 443.

**Q9. Why should SSH access be restricted?**

Restricting SSH access reduces exposure to unauthorized login attempts and network attacks.

## 18. Practical Lab (Future Practice)

In a future Azure lab, we will:

1. Create an Azure Virtual Network.
2. Create Web and App subnets.
3. Create a Network Security Group.
4. Configure inbound rules.
5. Associate the NSG with a subnet or network interface.
6. Explore private IP addresses.
7. Understand VNet peering.
8. Verify network connectivity.

Note: VNet and NSG configuration is generally inexpensive or free to create, but related resources and networking features may incur charges. Check Azure pricing before deployment.

## Conclusion

Azure Virtual Network provides private networking for cloud resources.

Subnets organize workloads into logical network segments.

Network Security Groups control network traffic through security rules.

These concepts are essential for designing secure Azure infrastructure.
