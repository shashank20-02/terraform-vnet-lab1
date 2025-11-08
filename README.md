# 🌐 Project 1: Azure Virtual Network Setup using Terraform

## 🧩 Overview

This project demonstrates how to create a **basic Azure networking setup** using **Terraform**.  
You’ll build a Virtual Network (VNet) with two subnets, deploy two virtual machines, and secure them using **Network Security Groups (NSGs)**.

By the end of this project, you'll understand:

-   Azure VNet and subnet architecture
-   Public vs private IP usage
-   Network Security Group (NSG) rules
-   Terraform workflow for Azure infrastructure provisioning

---

## 🏗️ Architecture Diagram

```
+--------------------- Azure Subscription ---------------------+
|                                                             |
|  +------------------+           +------------------+         |
|  |  Frontend Subnet |           |  Backend Subnet  |         |
|  |  VM1 (WebServer) | <--->     |  VM2 (AppServer) |         |
|  +------------------+           +------------------+         |
|          |                             |                    |
|      [NSG-Frontend]               [NSG-Backend]             |
|                                                             |
|               <---- Virtual Network (VNet) ----->            |
|                                                             |
+-------------------------------------------------------------+
```

---

## ⚙️ Prerequisites

Before you begin, ensure you have:

1. **Azure Subscription** – [Get a free account](https://azure.microsoft.com/en-us/free/)
2. **Installed tools:**
    - [Terraform](https://developer.hashicorp.com/terraform/tutorials/azure-get-started/install-cli)
    - [Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli)
    - [VS Code](https://code.visualstudio.com/)
3. **Logged in to Azure:**
    ```bash
    az login
    ```

---

## 📁 Project Structure

```
azure-networking-basic/
│
├── main.tf          # Main Terraform configuration
├── variables.tf     # Input variables
├── outputs.tf       # Outputs (e.g., IP addresses)
├── terraform.tfvars # Variable values
└── README.md        # Documentation
```

---

## 🧠 Terraform Concepts Covered

-   `azurerm_resource_group`
-   `azurerm_virtual_network`
-   `azurerm_subnet`
-   `azurerm_network_interface`
-   `azurerm_network_security_group`
-   `azurerm_network_interface_security_group_association`
-   `azurerm_public_ip`
-   `azurerm_virtual_machine`

---

## 🚀 Deployment Steps

### 1️⃣ Initialize Terraform

```bash
terraform init
```

### 2️⃣ Validate Configuration

```bash
terraform validate
```

### 3️⃣ Preview Changes

```bash
terraform plan
```

### 4️⃣ Apply Configuration

```bash
terraform apply -auto-approve
```

✅ This will:

-   Create a resource group
-   Deploy a VNet with 2 subnets (frontend & backend)
-   Create 2 VMs (one per subnet)
-   Attach NSGs with basic allow/deny rules

---

## 🔍 Verify the Setup

### Check VNet and Subnets

```bash
az network vnet list -o table
```

### List Virtual Machines

```bash
az vm list -d -o table
```

### Test Connectivity

-   SSH or RDP into **Frontend VM**
-   Ping **Backend VM** using its private IP

---

## 🧹 Cleanup Resources

When done, destroy all resources to avoid unnecessary Azure costs:

```bash
terraform destroy -auto-approve
```

---

## 🧱 Possible Enhancements

-   Add Load Balancer for frontend
-   Add Bastion host for secure access
-   Automate with CI/CD using GitHub Actions or Azure DevOps

---

## 📚 References

-   [Terraform AzureRM Provider Docs](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
-   [Azure Networking Fundamentals](https://learn.microsoft.com/en-us/training/modules/azure-networking-fundamentals/)
-   [Terraform on Azure – Microsoft Learn](https://learn.microsoft.com/en-us/azure/developer/terraform/)

---

## 👨‍💻 Author

**Shashank Sharma**  
Cloud Engineer | Terraform & Azure Enthusiast  
🌐 [LinkedIn](#) • 🐙 [GitHub](#)

---

> 💡 **Tip:** Commit your Terraform `.tf` files to GitHub to showcase this as part of your **Cloud Infrastructure Portfolio Project**.
