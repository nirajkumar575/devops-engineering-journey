# Azure DNS and Private DNS Zones

## 1. What is DNS?

DNS stands for Domain Name System.

It translates human-readable domain names into IP addresses.

Example:

```text
www.example.com → 93.184.216.34
```

Without DNS, users would need to remember IP addresses to access websites and services.

## 2. What is Azure DNS?

Azure DNS is a hosting service for DNS domains. It allows you to manage DNS records using Azure.

Key features:

- Host public DNS domains.
- Manage DNS records.
- Integrate DNS management with Azure resources.
- Manage DNS through Azure Portal, CLI, and Infrastructure as Code.

## 3. Types of Azure DNS

| Type | Purpose |
|---|---|
| Azure Public DNS | Resolves publicly accessible domain names. |
| Azure Private DNS | Resolves domain names inside connected Azure virtual networks. |

## 4. Azure Public DNS

Azure Public DNS hosts DNS zones that are accessible from the internet.

Example:

```text
example.com
www.example.com
api.example.com
```

Common DNS record types:

| Record | Purpose |
|---|---|
| A | Maps a hostname to an IPv4 address. |
| AAAA | Maps a hostname to an IPv6 address. |
| CNAME | Maps one hostname to another hostname. |
| MX | Defines mail servers. |
| TXT | Stores text information, often used for domain verification. |
| NS | Identifies authoritative name servers. |
| PTR | Used for reverse DNS lookup. |

## 5. What is Azure Private DNS?

Azure Private DNS provides name resolution within Azure virtual networks.

It allows internal services to communicate using private domain names instead of hardcoded private IP addresses.

Example:

```text
app.internal.local → 10.0.1.10
db.internal.local  → 10.0.2.10
```

These names are intended for internal network resolution, not public internet access.

## 6. Private DNS Zone

A Private DNS Zone is a DNS zone used for internal name resolution.

Example zone:

```text
internal.local
```

Example records:

| Name | Type | IP Address |
|---|---|---|
| app | A | 10.0.1.10 |
| database | A | 10.0.2.10 |
| monitoring | A | 10.0.3.10 |

The resulting names are:

```text
app.internal.local
database.internal.local
monitoring.internal.local
```

## 7. Virtual Network Links

A Private DNS Zone must be linked to a Virtual Network so that resources in that network can resolve its records.

Important options:

- Registration enabled: Allows supported VM records to be automatically registered.
- Registration disabled: Allows name resolution without automatic VM record registration.

A DNS zone can be linked to multiple virtual networks, subject to Azure configuration and limits.

## 8. Private DNS and Private Endpoints

Private Endpoints provide private IP addresses for Azure services inside a Virtual Network.

Private DNS helps clients resolve the service hostname to the private IP address.

Example:

```text
Azure SQL Server
       |
       v
Private Endpoint
       |
       v
Private IP: 10.0.1.5
       |
       v
Private DNS Zone
       |
       v
SQL hostname resolves to private IP
```

For Azure SQL Database, the commonly used Private DNS Zone is:

```text
privatelink.database.windows.net
```

For Azure Storage Blob:

```text
privatelink.blob.core.windows.net
```

Use the DNS zone appropriate to the Azure service and follow its Private Endpoint DNS configuration.

## 9. Azure CLI Commands

### Login to Azure

```bash
az login
```

### List DNS zones

```bash
az network dns zone list --output table
```

### Create a Public DNS Zone

```bash
az network dns zone create \
  --resource-group DevOps-Practice-RG \
  --name example.com
```

### List Private DNS Zones

```bash
az network private-dns zone list \
  --resource-group DevOps-Practice-RG \
  --output table
```

### Create a Private DNS Zone

```bash
az network private-dns zone create \
  --resource-group DevOps-Practice-RG \
  --name internal.local
```

### Link a Virtual Network

```bash
az network private-dns link vnet create \
  --resource-group DevOps-Practice-RG \
  --zone-name internal.local \
  --name internal-vnet-link \
  --virtual-network my-vnet \
  --registration-enabled false
```

Replace `my-vnet` with the actual Virtual Network name in your resource group.

### List Virtual Network Links

```bash
az network private-dns link vnet list \
  --resource-group DevOps-Practice-RG \
  --zone-name internal.local \
  --output table
```

### Create an A Record

```bash
az network private-dns record-set a add-record \
  --resource-group DevOps-Practice-RG \
  --zone-name internal.local \
  --record-set-name app \
  --ipv4-address 10.0.1.10
```

### List DNS Records

```bash
az network private-dns record-set list \
  --resource-group DevOps-Practice-RG \
  --zone-name internal.local \
  --output table
```

## 10. DNS Troubleshooting Commands

Linux commands:

```bash
nslookup app.internal.local
```

```bash
dig app.internal.local
```

```bash
getent hosts app.internal.local
```

Check DNS configuration:

```bash
cat /etc/resolv.conf
```

Windows command:

```powershell
nslookup app.internal.local
```

## 11. Common DNS Problems

| Problem | Possible Reason |
|---|---|
| Domain not resolving | Missing DNS record. |
| Private hostname not resolving | Private DNS zone not linked to the VNet. |
| Wrong IP returned | Incorrect or outdated DNS record. |
| Private Endpoint resolves publicly | Private DNS integration is missing or misconfigured. |
| One VNet can resolve but another cannot | Missing VNet link or DNS forwarding configuration. |

## 12. DNS Best Practices

- Use Azure Private DNS for internal service discovery.
- Avoid hardcoding private IP addresses in applications.
- Link the required Virtual Networks to Private DNS Zones.
- Use appropriate Private DNS Zones for Private Endpoints.
- Avoid creating duplicate or conflicting DNS records.
- Configure DNS forwarding carefully when using custom DNS servers.
- Monitor DNS resolution failures.
- Document DNS zones and record ownership.

## 13. DevOps Real-World Use Cases

A DevOps Engineer may use Azure DNS for:

1. Hosting DNS records for application domains.
2. Connecting application services through private DNS.
3. Configuring private access to Azure SQL Database.
4. Resolving internal services across virtual networks.
5. Supporting secure application deployments.
6. Troubleshooting DNS issues in cloud environments.

## 14. Interview Questions and Answers

**Q1. What is DNS?**

DNS translates domain names into IP addresses.

**Q2. What is Azure DNS?**

Azure DNS is a service for hosting and managing DNS domains and records.

**Q3. What is Azure Private DNS?**

It provides DNS name resolution within linked Azure Virtual Networks.

**Q4. What is a Private DNS Zone?**

It is a DNS zone used to resolve private domain names inside connected virtual networks.

**Q5. What is a Virtual Network Link?**

It connects an Azure Private DNS Zone to a Virtual Network so resources can resolve its DNS records.

**Q6. What is the difference between Public DNS and Private DNS?**

Public DNS supports public name resolution, while Private DNS supports internal name resolution within connected networks.

**Q7. Why is Private DNS important for Private Endpoints?**

It allows clients to resolve an Azure service hostname to its private endpoint IP address.

**Q8. Which DNS zone is commonly used for Azure SQL Private Endpoints?**

`privatelink.database.windows.net`

**Q9. Which command checks DNS resolution in Linux?**

```bash
nslookup
```

or

```bash
dig
```

**Q10. What happens if a Private DNS Zone is not linked to the required VNet?**

Resources in that VNet may not be able to resolve records from that Private DNS Zone through Azure-provided DNS.

## 15. Future Practical Lab

In a future Azure lab, we will:

1. Create an Azure Private DNS Zone.
2. Link it to an existing Virtual Network.
3. Create an A record.
4. Verify DNS resolution from a connected VM.
5. Configure DNS for an Azure Private Endpoint.
6. Troubleshoot DNS resolution problems.

**Cost Warning:** DNS zones and records generally have usage-based charges. Virtual Machines, Private Endpoints, and networking resources may create additional costs. Check Azure pricing before creating resources and delete unused lab resources.

## Conclusion

Azure DNS and Private DNS are important for cloud networking, application connectivity, and secure service discovery.

A DevOps Engineer should understand how DNS records, Private DNS Zones, Virtual Network Links, and Private Endpoints work together.
