# Azure Bastion and VPN Gateway

## 1. Introduction

Azure Bastion and Azure VPN Gateway are networking services that help administrators securely access Azure resources and connect networks.

They solve different problems:

- Azure Bastion: Securely connects to Azure Virtual Machines without exposing their RDP or SSH ports to the public internet.
- Azure VPN Gateway: Connects Azure Virtual Networks to other networks through encrypted VPN tunnels.

## 2. What is Azure Bastion?

Azure Bastion is a managed Azure service that provides secure RDP and SSH connectivity to Virtual Machines through the Azure Portal or supported client workflows.

You do not need to assign a public IP address to the target VM for Bastion connectivity.

### How Azure Bastion Works

```text
Administrator
      |
      v
Azure Portal
      |
      v
Azure Bastion
      |
      v
Azure Virtual Network
      |
      v
Private Virtual Machine
```

### Key Features

- Secure RDP and SSH connectivity.
- No public IP required on the target VM.
- Browser-based access through Azure Portal.
- Managed by Microsoft.
- Supports access to Windows and Linux VMs.

## 3. Azure Bastion Subnet

Azure Bastion requires a dedicated subnet named:

```text
AzureBastionSubnet
```

Important points:

- The subnet name must be exactly `AzureBastionSubnet`.
- It must be in the Virtual Network where Bastion is deployed.
- The subnet must meet Azure's current size and configuration requirements.
- Standard Bastion deployments commonly require a subnet of at least /26; verify the requirements for the selected SKU.

## 4. What is Azure VPN Gateway?

Azure VPN Gateway is a managed service that connects Azure Virtual Networks to other networks through encrypted VPN connections.

It can connect:

- On-premises data centers to Azure.
- Remote office networks to Azure.
- One Azure Virtual Network to another Azure Virtual Network.

## 5. Types of VPN Connections

| Connection Type | Purpose |
|---|---|
| Site-to-Site VPN | Connects an on-premises network to an Azure VNet. |
| Point-to-Site VPN | Connects an individual client computer to an Azure VNet. |
| VNet-to-VNet VPN | Connects two Azure Virtual Networks. |

## 6. Site-to-Site VPN

A Site-to-Site VPN connects an on-premises network to an Azure Virtual Network through an encrypted VPN tunnel.

Example:

```text
On-Premises Network
       |
       v
On-Premises VPN Device
       |
       v
Internet
       |
       v
Azure VPN Gateway
       |
       v
Azure Virtual Network
       |
       v
Azure Virtual Machines
```

Use case:

A company has an office data center and wants its servers to communicate securely with Azure resources.

## 7. Point-to-Site VPN

Point-to-Site VPN connects an individual computer to an Azure Virtual Network.

Example:

```text
Developer Laptop
       |
       v
VPN Client
       |
       v
Internet
       |
       v
Azure VPN Gateway
       |
       v
Azure Virtual Network
```

Use case:

A DevOps Engineer working remotely needs secure access to private Azure resources.

## 8. VNet-to-VNet VPN

VNet-to-VNet VPN connects two Azure Virtual Networks using VPN tunnels.

Example:

```text
VNet-Production
       |
       v
VPN Gateway
       |
       v
Encrypted VPN Tunnel
       |
       v
VPN Gateway
       |
       v
VNet-Development
```

Use case:

An organization wants communication between separate production and development networks.

## 9. Azure Bastion vs VPN Gateway

| Feature | Azure Bastion | Azure VPN Gateway |
|---|---|---|
| Main purpose | VM access | Network connectivity |
| Access method | RDP/SSH | VPN tunnel |
| Target | Individual VMs | Networks |
| Public IP on target VM | Not required | Depends on architecture |
| Common use | Secure VM administration | Connect remote networks or clients |

## 10. Azure CLI: Azure Bastion

### List Virtual Networks

```bash
az network vnet list \
  --resource-group DevOps-Practice-RG \
  --output table
```

### List Bastion Hosts

```bash
az network bastion list \
  --resource-group DevOps-Practice-RG \
  --output table
```

### Show Bastion Details

```bash
az network bastion show \
  --name my-bastion \
  --resource-group DevOps-Practice-RG \
  --output table
```

Replace `my-bastion` with your actual Bastion name.

## 11. Azure CLI: VPN Gateway

### List VPN Gateways

```bash
az network vnet-gateway list \
  --resource-group DevOps-Practice-RG \
  --output table
```

### Show VPN Gateway

```bash
az network vnet-gateway show \
  --name my-vpn-gateway \
  --resource-group DevOps-Practice-RG \
  --output table
```

### List VPN Connections

```bash
az network vpn-connection list \
  --resource-group DevOps-Practice-RG \
  --output table
```

### Show VPN Connection

```bash
az network vpn-connection show \
  --name my-vpn-connection \
  --resource-group DevOps-Practice-RG \
  --output table
```

These commands inspect existing resources. They do not create a Bastion host or VPN Gateway.

## 12. Security Best Practices

- Avoid exposing SSH port 22 and RDP port 3389 directly to the public internet.
- Use Azure Bastion for administrative VM access where appropriate.
- Use strong authentication and least-privilege access.
- Use supported VPN protocols and secure configurations.
- Monitor VPN connectivity and gateway health.
- Keep network security groups properly configured.
- Review access permissions regularly.

## 13. Common Troubleshooting

| Problem | Possible Reason |
|---|---|
| Bastion connection fails | Incorrect subnet or NSG configuration. |
| SSH connection fails | SSH service or VM configuration issue. |
| RDP connection fails | RDP service or Windows firewall issue. |
| VPN tunnel is down | Incorrect VPN configuration or connectivity issue. |
| Networks cannot communicate | Routing, address-space overlap, or firewall issue. |

## 14. DevOps Real-World Use Cases

A DevOps Engineer may use these services to:

1. Securely access Azure Linux and Windows VMs.
2. Connect on-premises infrastructure to Azure.
3. Provide secure remote access to private resources.
4. Connect separate Azure environments.
5. Troubleshoot private network connectivity.
6. Reduce exposure of administrative ports.

## 15. Interview Questions and Answers

**Q1. What is Azure Bastion?**

Azure Bastion provides secure RDP and SSH access to Azure VMs without requiring public IP addresses on those VMs.

**Q2. What is Azure VPN Gateway?**

It is a managed service that provides encrypted VPN connectivity between Azure and other networks.

**Q3. What is Site-to-Site VPN?**

It connects an on-premises network to an Azure Virtual Network.

**Q4. What is Point-to-Site VPN?**

It connects an individual client device to an Azure Virtual Network.

**Q5. What is VNet-to-VNet VPN?**

It connects two Azure Virtual Networks through VPN connectivity.

**Q6. Does Azure Bastion require a public IP on the target VM?**

No. The target VM can use only a private IP address.

**Q7. What is AzureBastionSubnet?**

It is the dedicated subnet required for Azure Bastion deployment.

**Q8. What is the difference between Bastion and VPN Gateway?**

Bastion provides administrative access to VMs, while VPN Gateway connects networks or individual client devices.

**Q9. Why should SSH and RDP ports not be exposed publicly?**

Public exposure increases the attack surface and risk of unauthorized access.

**Q10. Can Azure VPN Gateway connect an on-premises network to Azure?**

Yes. Site-to-Site VPN is commonly used for this purpose.

## 16. Future Practical Lab

In a future lab, we will:

1. Review an existing Azure Virtual Network.
2. Understand the AzureBastionSubnet requirement.
3. Inspect Bastion resources using Azure CLI.
4. Understand Site-to-Site and Point-to-Site VPN architectures.
5. Inspect VPN Gateway and connection status.
6. Review network security and connectivity troubleshooting.

**Cost Warning:** Azure Bastion and VPN Gateway can generate significant hourly charges. Do not deploy them just for practice without checking current pricing. Use existing resources or architecture diagrams for initial learning, and remove billable resources when no longer needed.

## Conclusion

Azure Bastion and VPN Gateway are important Azure networking services.

A DevOps Engineer should understand secure VM access, VPN connectivity, subnet requirements, routing, and network security.
