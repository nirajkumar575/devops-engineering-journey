# Azure Hub-and-Spoke Network Architecture

## 1. What Is Hub-and-Spoke Architecture?

Hub-and-Spoke is a network topology used to connect multiple Virtual Networks in Microsoft Azure.

It consists of:

- Hub VNet: Central network that provides shared services.
- Spoke VNets: Separate networks that host applications and workloads.

This architecture helps organizations manage networking, security, and connectivity centrally.

## 2. Why Use Hub-and-Spoke Architecture?

Organizations use this architecture to:

- Centralize network security.
- Share common network services.
- Separate application environments.
- Reduce network complexity.
- Control communication between workloads.
- Connect on-premises networks to Azure.
- Support enterprise-scale cloud infrastructure.

## 3. Hub-and-Spoke Architecture Diagram

```text
                    On-Premises Network
                            |
                            |
                       VPN Gateway
                            |
                            v
                    +---------------+
                    |    Hub VNet   |
                    |               |
                    | Azure Firewall|
                    | VPN Gateway   |
                    | Shared DNS    |
                    +-------+-------+
                            |
                +-----------+-----------+
                |                       |
                v                       v
          +-----------+           +-----------+
          | Spoke 1   |           | Spoke 2   |
          |           |           |           |
          | Web App   |           | Database  |
          | API       |           | Services  |
          +-----------+           +-----------+
```

This is a simplified conceptual architecture. Production designs may include additional network components.

## 4. What Is a Hub VNet?

A Hub VNet is the central network that provides shared services.

It may contain:

- Azure Firewall
- VPN Gateway
- ExpressRoute Gateway
- DNS services
- Bastion
- Shared network monitoring

The hub acts as a central connectivity point.

## 5. What Is a Spoke VNet?

A Spoke VNet hosts individual applications or workloads.

Examples:

| Spoke VNet | Workload |
|---|---|
| Development Spoke | Development applications |
| Testing Spoke | Testing applications |
| Production Spoke | Production applications |
| Database Spoke | Database workloads |

Spokes can be isolated from each other or connected through approved network routes.

## 6. What Is VNet Peering?

VNet Peering connects two Azure Virtual Networks using Microsoft's backbone network.

Important features:

- Private connectivity between VNets.
- Low-latency communication.
- Traffic does not require a public internet gateway.
- Peering is not transitive by default.

Example:

```text
          Hub VNet
          /      \
         /        \
        v          v
   Spoke 1       Spoke 2
```

Each spoke has its own peering connection with the hub.

**Important:** If Spoke 1 needs to communicate with Spoke 2 through the hub, additional routing and forwarding configuration may be required.

## 7. Important Networking Components

| Component | Purpose |
|---|---|
| Virtual Network | Provides private network isolation |
| VNet Peering | Connects virtual networks |
| Azure Firewall | Centralized network traffic filtering |
| Network Security Group | Controls inbound and outbound traffic |
| VPN Gateway | Connects Azure to remote networks |
| ExpressRoute | Private connectivity to Azure |
| Route Table | Controls network traffic routing |
| Private DNS Zone | Resolves private DNS records |
| Azure Bastion | Secure VM access through the Azure portal |

## 8. Hub-and-Spoke Traffic Flow

Example: A user accesses an application hosted in a spoke network.

```text
User
 |
 v
Application Gateway
 |
 v
Hub VNet
 |
 v
Azure Firewall
 |
 v
Spoke VNet
 |
 v
Application Server
```

The actual traffic path depends on the routing and security configuration.

## 9. Azure CLI: Create Virtual Networks

Sign in to Azure:

```bash
az login
```

Check the active subscription:

```bash
az account show
```

Create a resource group:

```bash
az group create \
  --name Network-Practice-RG \
  --location centralindia
```

Create a Hub VNet:

```bash
az network vnet create \
  --resource-group Network-Practice-RG \
  --name Hub-VNet \
  --address-prefixes 10.0.0.0/16 \
  --subnet-name Hub-Subnet \
  --subnet-prefixes 10.0.1.0/24
```

Create a Spoke VNet:

```bash
az network vnet create \
  --resource-group Network-Practice-RG \
  --name Spoke-VNet \
  --address-prefixes 10.1.0.0/16 \
  --subnet-name App-Subnet \
  --subnet-prefixes 10.1.1.0/24
```

## 10. Configure VNet Peering

Create Hub-to-Spoke peering:

```bash
az network vnet peering create \
  --resource-group Network-Practice-RG \
  --name Hub-To-Spoke \
  --vnet-name Hub-VNet \
  --remote-vnet Spoke-VNet \
  --allow-vnet-access
```

Create Spoke-to-Hub peering:

```bash
az network vnet peering create \
  --resource-group Network-Practice-RG \
  --name Spoke-To-Hub \
  --vnet-name Spoke-VNet \
  --remote-vnet Hub-VNet \
  --allow-vnet-access
```

Check peering status:

```bash
az network vnet peering list \
  --resource-group Network-Practice-RG \
  --vnet-name Hub-VNet \
  --output table
```

A successful peering should show the `Connected` state.

These commands create a basic peering configuration. They do not automatically configure Azure Firewall, custom routing, DNS forwarding, or secure transit between spokes.

## 11. Security Best Practices

- Use Azure Firewall for centralized inspection where appropriate.
- Apply Network Security Groups.
- Use separate address spaces for each VNet.
- Avoid overlapping IP address ranges.
- Restrict unnecessary network communication.
- Use private endpoints for supported services.
- Monitor network traffic.
- Review route tables and firewall rules regularly.

## 12. Common Production Problems

| Problem | Possible Cause |
|---|---|
| VNet peering not connected | Incorrect peering configuration |
| Application cannot communicate | NSG or firewall rules |
| Spoke cannot reach another spoke | Missing routing or forwarding |
| DNS resolution failure | Incorrect DNS configuration |
| VPN connectivity failure | Gateway or route configuration |
| IP address conflict | Overlapping VNet address ranges |

## 13. DevOps Engineer Responsibilities

A DevOps Engineer may:

- Deploy VNets using Terraform or Bicep.
- Configure VNet peering.
- Manage subnet address spaces.
- Maintain route tables.
- Configure network security.
- Troubleshoot connectivity.
- Monitor network traffic.
- Automate network infrastructure deployments.

## 14. Interview Questions

**Q1. What is Hub-and-Spoke architecture?**

It is a network design where a central hub provides shared services and connects multiple spoke networks.

**Q2. What is a Hub VNet?**

A Hub VNet is the central network used for shared services and connectivity.

**Q3. What is a Spoke VNet?**

A Spoke VNet hosts individual workloads such as applications, databases, and development environments.

**Q4. What is VNet Peering?**

VNet Peering connects two Azure Virtual Networks over Microsoft's backbone network.

**Q5. Is VNet Peering transitive?**

No. VNet peering is not transitive by default.

**Q6. What is Azure Firewall?**

Azure Firewall is a managed network security service that filters and controls network traffic.

**Q7. Why use Hub-and-Spoke architecture?**

It provides centralized security, shared services, network segmentation, and easier enterprise network management.

**Q8. What is the difference between VPN Gateway and ExpressRoute?**

VPN Gateway provides encrypted connectivity over the internet, while ExpressRoute provides private connectivity through an ExpressRoute connectivity provider.

## 15. Future Practical Lab

In a future lab, we will:

1. Create a Hub VNet.
2. Create two Spoke VNets.
3. Configure VNet peering.
4. Deploy Network Security Groups.
5. Configure custom routes.
6. Explore Azure Firewall.
7. Test network connectivity.
8. Monitor network traffic.
9. Automate deployment using Terraform.

**Cost Warning:** Basic VNets and peering have different cost considerations from services such as Azure Firewall, VPN Gateway, Bastion, and ExpressRoute. Those additional services can incur significant charges. Check pricing before deployment.

## Conclusion

Hub-and-Spoke is an important Azure enterprise networking architecture.

A DevOps Engineer should understand VNets, peering, routing, firewalls, DNS, network security, and Infrastructure as Code.
