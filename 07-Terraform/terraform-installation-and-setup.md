# Terraform Installation and Setup

## 1. Introduction

Before working with Terraform, we need to install the Terraform CLI.

Terraform CLI allows us to execute commands to initialize, validate, plan, apply, and destroy infrastructure.

Terraform can be installed on:

- Windows
- Linux (Ubuntu)
- macOS
- Cloud-based environments

## 2. Terraform Installation on Windows

### Step 1: Download Terraform

1. Open the official HashiCorp website:
   https://developer.hashicorp.com/terraform/install
2. Select Windows.
3. Download the appropriate AMD64 or ARM64 package according to your system.
4. Extract the downloaded ZIP file.
5. Place `terraform.exe` in a permanent folder, for example:

```text
C:\Terraform
```

### Step 2: Configure PATH

1. Open Windows Search.
2. Search for Environment Variables.
3. Select Edit the system environment variables.
4. Open Environment Variables.
5. Find the Path variable.
6. Add:

```text
C:\Terraform
```

7. Save the changes.

### Step 3: Verify Installation

Open a new Command Prompt or PowerShell window.

Run:

```powershell
terraform version
```

If Terraform is installed correctly, it displays the installed version.

## 3. Terraform Installation on Ubuntu Linux

Terraform can be installed on Ubuntu using HashiCorp's official Linux package repository.

### Step 1: Update Packages

```bash
sudo apt-get update
```

### Step 2: Install Required Packages

```bash
sudo apt-get install -y gnupg software-properties-common curl
```

### Step 3: Add HashiCorp GPG Key

```bash
wget -O- https://apt.releases.hashicorp.com/gpg | \
gpg --dearmor | \
sudo tee /usr/share/keyrings/hashicorp-archive-keyring.gpg > /dev/null
```

### Step 4: Add HashiCorp Repository

```bash
echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(. /etc/os-release && echo $VERSION_CODENAME) main" | \
sudo tee /etc/apt/sources.list.d/hashicorp.list
```

### Step 5: Update Package List

```bash
sudo apt-get update
```

### Step 6: Install Terraform

```bash
sudo apt-get install terraform
```

### Step 7: Verify Installation

```bash
terraform version
```

**Note:** These commands require a supported Ubuntu release and internet access. Check the official installation documentation if the repository does not support your Ubuntu version.

## 4. Terraform in Azure Cloud Shell

Azure Cloud Shell is a browser-based shell environment provided by Microsoft Azure.

It provides a convenient environment for managing Azure resources.

### Step 1: Open Azure Portal

https://portal.azure.com

### Step 2: Open Cloud Shell

1. Sign in to Azure Portal.
2. Click the Cloud Shell icon.
3. Select Bash.

### Step 3: Check Terraform Availability

Run:

```bash
terraform version
```

If Terraform is already available, the installed version will be displayed.

If the command is not found, follow the current Terraform installation instructions for your Cloud Shell environment. Do not assume Terraform is preinstalled.

## 5. Create Your First Terraform Project

After installation, create a project directory.

```bash
mkdir terraform-practice
```

Move inside the directory:

```bash
cd terraform-practice
```

Create a configuration file:

```bash
touch main.tf
```

Check the directory:

```bash
ls -l
```

Expected structure:

```text
terraform-practice/
└── main.tf
```

## 6. Understanding Terraform File Extensions

Terraform uses `.tf` files for configuration.

| File | Purpose |
|---|---|
| `main.tf` | Main infrastructure configuration |
| `variables.tf` | Input variable definitions |
| `outputs.tf` | Output definitions |
| `providers.tf` | Provider configuration |
| `terraform.tfvars` | Variable values |

These are common naming conventions. Terraform can load configuration from multiple `.tf` files in the same directory.

## 7. Create a Basic Terraform Configuration

Open `main.tf` and add:

```hcl
terraform {
  required_version = ">= 1.0"
}
```

This configuration specifies a minimum Terraform CLI version.

Initialize the directory:

```bash
terraform init
```

Since this basic configuration does not declare any providers, Terraform does not need to download a cloud provider plugin.

Validate the configuration:

```bash
terraform validate
```

Format the file:

```bash
terraform fmt
```

## 8. Important Commands for Verification

| Command | Purpose |
|---|---|
| `terraform version` | Check installed version |
| `terraform -help` | Display command help |
| `terraform init` | Initialize the working directory |
| `terraform fmt` | Format configuration |
| `terraform validate` | Validate configuration |

## 9. Important Setup Considerations

- Download Terraform only from official sources.
- Use a supported Terraform version.
- Keep Terraform updated according to project requirements.
- Avoid installing unnecessary tools on low-resource systems.
- Never store cloud credentials directly in configuration files.
- Do not commit sensitive files to GitHub.
- Verify cloud costs before provisioning infrastructure.

## 10. Interview Questions and Answers

**Q1. What is Terraform CLI?**

Terraform CLI is a command-line tool used to manage infrastructure using Terraform configuration files.

**Q2. How do you check the Terraform version?**

```bash
terraform version
```

**Q3. Which file extension does Terraform use?**

Terraform uses the `.tf` extension for configuration files.

**Q4. What is the purpose of `terraform init`?**

It initializes the working directory and downloads required providers and modules.

**Q5. What is the purpose of `terraform validate`?**

It checks whether the Terraform configuration is syntactically valid and internally consistent.

**Q6. Can Terraform run on Linux?**

Yes. Terraform supports Linux distributions such as Ubuntu.

**Q7. Can we use Terraform with Azure Cloud Shell?**

Yes, provided the Terraform CLI is available in the Cloud Shell environment.

---

**Conclusion:** Installing Terraform CLI is the first step toward automating cloud infrastructure using Infrastructure as Code.
