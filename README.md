<a id="top"></a>

# 🚀 NextOps Industrial Condition Monitoring Dashboard — Azure Infrastructure as Code

<p align="center">
  <img src="https://img.shields.io/badge/Terraform-IaC-7B42BC?style=for-the-badge&logo=terraform&logoColor=white" alt="Terraform IaC" />
  <img src="https://img.shields.io/badge/Microsoft-Azure-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white" alt="Microsoft Azure" />
  <img src="https://img.shields.io/badge/Azure_DevOps-3--Stage_CI%2FCD-0078D7?style=for-the-badge&logo=azuredevops&logoColor=white" alt="Azure DevOps CI/CD" />
  <img src="https://img.shields.io/badge/Provider-AzureRM_5.3.0-5C2D91?style=for-the-badge&logo=terraform&logoColor=white" alt="AzureRM 5.3.0" />
  <img src="https://img.shields.io/badge/Nginx-Ubuntu_22.04_LTS-009639?style=for-the-badge&logo=nginx&logoColor=white" alt="Nginx Ubuntu 22.04" />
  <img src="https://img.shields.io/badge/Status-Production_Ready-success?style=for-the-badge" alt="Status" />
</p>

<p align="center">
  <b>End-to-End Infrastructure as Code &amp; Automated CI/CD Pipeline on Microsoft Azure</b><br />
  <sub>660 MW Industrial Power Plant Digital Twin &bull; Reusable Terraform Modules &bull; Multi-Environment Architecture</sub>
</p>

<p align="center">
  <a href="#-project-overview">Overview</a> &bull;
  <a href="#-architecture-diagram">Architecture</a> &bull;
  <a href="#-terraform-modules">Modules</a> &bull;
  <a href="#-cicd-pipeline">CI/CD Pipeline</a> &bull;
  <a href="#-branching-strategy">Branching</a> &bull;
  <a href="#-repository-structure">Structure</a> &bull;
  <a href="#-quick-start">Quick Start</a> &bull;
  <a href="#-security-checklist">Security</a> &bull;
  <a href="#-author">Author</a>
</p>

<p align="center">
  <img src="./assets/nextops-banner.webp" alt="NextOps Industrial Condition Monitoring Dashboard — Terraform IaC & Azure DevOps CI/CD Showcase" width="100%" />
</p>

---

## 📌 Project Overview

This repository showcases the end-to-end **Microsoft Azure Infrastructure as Code (IaC)** and **Azure DevOps CI/CD automation** built for the **NextOps Industrial Condition Monitoring Dashboard** — a 660 MW thermal power plant digital twin platform.

Instead of manually provisioning cloud resources in the Azure Portal, everything is defined declaratively using **reusable Terraform modules** (`for_each` pattern), backed by **Azure Blob Storage remote state**, and deployed automatically through a **3-stage Azure DevOps YAML pipeline** (`TerraformInit` → `TerraformPlan` → `TerraformApply`).

### 🎯 Key Highlights

| Feature | Details |
|---|---|
| 🧱 **Modular Terraform** | 5 reusable local modules provisioning 8 interconnected Azure resources |
| ⚙️ **Automated CI/CD** | 3-stage Azure DevOps pipeline on Microsoft-hosted agents (`ubuntu-latest`) |
| ☁️ **Remote State** | Azure Blob Storage backend (`yogistorage1234` / `ycontainer` / `ytfsate`) |
| 🌐 **Zero-Touch Web Server** | Ubuntu 22.04 LTS VM automatically bootstrapped with **Nginx** via `custom_data` |
| 🔀 **Multi-Environment** | Dedicated `dev` and `prod` environments designed for trunk-based promotion |
| 🔐 **Approval-Ready** | Deployment job bound to Azure DevOps `dev` environment for gate checks |

<p align="right"><a href="#top">⬆️ Back to top</a></p>

---

## 🏗️ Architecture Diagram

> 💡 **Interactive:** On GitHub, you can hover, pan, and zoom this Mermaid diagram directly in the browser.

```mermaid
flowchart TD
    TF["Terraform Root Module<br/>(nextops-infra/environments/dev)"] --> RG["Resource Group<br/>rg-Nextops-y (Central India)"]
    RG --> VNET["Virtual Network<br/>vnet-Nextops-y (10.0.0.0/16)"]
    RG --> PIP["Public IP (Static)<br/>pip-frontend-vm-Nextops-y"]
    VNET --> SUBNET["Subnet<br/>frontend-subnet-Nextops-y (10.0.1.0/24)"]

    SUBNET -.->|"data lookup"| NIC["Network Interface<br/>nic-frontend-vm-Nextops-y"]
    PIP -.->|"data lookup"| NIC

    NSG["Network Security Group<br/>nsg-frontend-vm-Nextops-y<br/>Inbound: TCP 22 (SSH), TCP 80 (HTTP)"] --> ASSOC["NSG ↔ NIC Association"]
    NIC --> ASSOC
    NIC --> VM["Linux Virtual Machine<br/>frontend-vm-Nextops-y<br/>Standard_D2s_v5 • Ubuntu 22.04 LTS"]
    VM --> NGINX["Nginx Web Server<br/>Auto-installed via custom_data"]
```

<details>
<summary><b>📋 Click to expand: Azure Resource Inventory Table</b></summary>

<br />

| Resource | Name (Dev) | Configuration |
|---|---|---|
| **Resource Group** | `rg-Nextops-y` | Region: `Central India` |
| **Virtual Network** | `vnet-Nextops-y` | Address Space: `10.0.0.0/16` |
| **Subnet** | `frontend-subnet-Nextops-y` | Prefix: `10.0.1.0/24` *(expandable for backend & DB tiers)* |
| **Public IP** | `pip-frontend-vm-Nextops-y` | Allocation: `Static` |
| **Network Security Group** | `nsg-frontend-vm-Nextops-y` | Inbound Allow: TCP `22` (SSH) & TCP `80` (HTTP) |
| **Network Interface** | `nic-frontend-vm-Nextops-y` | Dynamic private IP + Static public IP attached |
| **NSG–NIC Association** | `nsg-nic-associations` | Enforces NSG rules on VM network interface |
| **Linux Virtual Machine** | `frontend-vm-Nextops-y` | `Standard_D2s_v5`, Ubuntu `22_04-lts`, `Standard_LRS` OS disk, Nginx auto-start |

</details>

<p align="right"><a href="#top">⬆️ Back to top</a></p>

---

## 📦 Terraform Modules

All infrastructure is built from **5 reusable modules** under [`nextops-infra/modules/`](./nextops-infra/modules). Click any module below to inspect what it creates.

<details>
<summary><b>01. <code>azurerm_resource_group</code> — Logical Resource Container</b></summary>

- **Path:** [`nextops-infra/modules/azurerm_resource_group`](./nextops-infra/modules/azurerm_resource_group)
- **Resource:** `azurerm_resource_group.rg`
- **Pattern:** `for_each = var.rgs`
- **Inputs:** `rg_name`, `rg_location`

</details>

<details>
<summary><b>02. <code>azurerm_virtual_network</code> — Isolated Private Network</b></summary>

- **Path:** [`nextops-infra/modules/azurerm_virtual_network`](./nextops-infra/modules/azurerm_virtual_network)
- **Resource:** `azurerm_virtual_network.vnets`
- **Pattern:** `for_each = var.vnets` (`depends_on = [module.rg]`)
- **Inputs:** `vnet_name`, `location`, `resource_group_name`, `address_space`

</details>

<details>
<summary><b>03. <code>azurerm_subnet</code> — Network Segmentation</b></summary>

- **Path:** [`nextops-infra/modules/azurerm_subnet`](./nextops-infra/modules/azurerm_subnet)
- **Resource:** `azurerm_subnet.subnets`
- **Pattern:** `for_each = var.subnets` (`depends_on = [module.vnet]`)
- **Inputs:** `subnet_name`, `resource_group_name`, `virtual_network_name`, `address_prefixes`

</details>

<details>
<summary><b>04. <code>azurerm_public_ip</code> — Static Public IP Allocation</b></summary>

- **Path:** [`nextops-infra/modules/azurerm_public_ip`](./nextops-infra/modules/azurerm_public_ip)
- **Resource:** `azurerm_public_ip.pips`
- **Pattern:** `for_each = var.public_ips` (`depends_on = [module.rg]`)
- **Inputs:** `name`, `resource_group_name`, `location`, `allocation_method`

</details>

<details>
<summary><b>05. <code>azurerm_virtual_machine</code> — Compute, Security &amp; Nginx Bootstrap</b></summary>

- **Path:** [`nextops-infra/modules/azurerm_virtual_machine`](./nextops-infra/modules/azurerm_virtual_machine)
- **Data Sources (`data.tf`):** `azurerm_subnet.subnets`, `azurerm_public_ip.pips`
- **Resources (`main.tf`):**
  - `azurerm_network_security_group.nsgs` (Inbound TCP `22` & `80`)
  - `azurerm_network_interface.nics` (Dynamic private IP + Public IP)
  - `azurerm_network_interface_security_group_association.nsg-nic-associations`
  - `azurerm_linux_virtual_machine.vms` (`Canonical` Ubuntu `22_04-lts` + `custom_data` Nginx bootstrap)
- **Depends On:** `module.subnet`, `module.pips`

</details>

<p align="right"><a href="#top">⬆️ Back to top</a></p>

---

## ⚙️ CI/CD Pipeline

The **3-stage Azure DevOps YAML pipeline** is located at [`nextops-infra/azure-pipelines-dev.yml`](./nextops-infra/azure-pipelines-dev.yml).

```mermaid
flowchart LR
    PUSH["Git Push to main<br/>(dev/** or modules/**)"] --> S1

    subgraph S1["Stage 1: TerraformInit"]
        I1["Install Terraform"] --> I2["terraform init<br/>(azurerm remote backend)"]
    end

    S1 --> S2

    subgraph S2["Stage 2: TerraformPlan"]
        P1["Install + Init"] --> P2["terraform plan<br/>-out=tfplan"] --> P3["Publish Artifact:<br/>tfplan-dev"]
    end

    S2 --> S3

    subgraph S3["Stage 3: TerraformApply"]
        A1["Download tfplan-dev<br/>(env: dev)"] --> A2["Install + Init"] --> A3["terraform apply<br/>saved tfplan"]
    end
```

<details>
<summary><b>🔧 Click to expand: Pipeline Variables &amp; Backend Configuration</b></summary>

<br />

| Pipeline Variable | Value | Purpose |
|---|---|---|
| `pool.vmImage` | `ubuntu-latest` | Microsoft-hosted Linux build agent |
| `workingDirectory` | `$(System.DefaultWorkingDirectory)/environments/dev` | Dev Terraform root folder |
| `azureServiceConnection` | `yo_ser_con` | Azure Resource Manager service connection |
| `backendResourceGroup` | `rg-Nextops-y` | Storage account resource group |
| `backendStorageAccount` | `yogistorage1234` | Azure Blob Storage account for state |
| `backendContainer` | `ycontainer` | Blob container storing `.tfstate` |
| `backendKey` | `ytfsate` | Remote state file key |
| `terraformVersion` | `latest` | Installed via `TerraformInstaller@1` |

> [!NOTE]
> Because each stage runs on a fresh Microsoft-hosted agent, `terraform init` executes in all three stages to connect to the remote backend and fetch the `hashicorp/azurerm` (`5.3.0`) provider before planning or applying.

</details>

<p align="right"><a href="#top">⬆️ Back to top</a></p>

---

## 🌿 Branching Strategy

Changes follow a structured **Dev → QA → Prod** promotion flow:

```mermaid
flowchart LR
    FEAT["Feature Branch<br/>(feature/*)"] -->|"PR + Review"| DEV["Development<br/>(Dev Environment)"]
    DEV -->|"Validated Release"| QA["QA Environment<br/>(Integration Testing)"]
    QA -->|"Approval Gate"| MAIN["main Branch"]
    MAIN -->|"Production Deploy"| PROD["Production Environment<br/>(Live 660 MW Dashboard)"]
```

<p align="right"><a href="#top">⬆️ Back to top</a></p>

---

## 📂 Repository Structure

```text
Nextops-front-code/
│
├── assets/
│   └── nextops-banner.webp              # Showcase banner rendered in README
│
├── nextops-infra/                       # Primary Terraform IaC + Azure DevOps pipeline
│   ├── azure-pipelines-dev.yml          # 3-stage YAML pipeline (Init → Plan → Apply)
│   ├── README.md                        # Infrastructure-specific README
│   ├── environments/
│   │   ├── dev/                         # Active Dev config (main.tf, variables.tf, provider.tf, terraform.tfvars)
│   │   └── prod/                        # Production scaffold
│   └── modules/
│       ├── azurerm_resource_group/
│       ├── azurerm_virtual_network/
│       ├── azurerm_subnet/
│       ├── azurerm_public_ip/
│       └── azurerm_virtual_machine/     # NSG, NIC, association & Ubuntu 22.04 + Nginx VM
│
├── Nextops-infra-code/                  # Earlier snapshot of Terraform modules & environments
│
└── README.md                            # This interactive documentation page
```

> [!TIP]
> Consider consolidating `Nextops-infra-code/` into `nextops-infra/` and adding a `.gitignore` file to keep the repository clean and avoid duplicate Terraform configurations.

<p align="right"><a href="#top">⬆️ Back to top</a></p>

---

## 🚀 Quick Start

<details open>
<summary><b>Step-by-Step Local Deployment Guide (PowerShell)</b></summary>

#### 1. Verify Prerequisites

```powershell
terraform version
az version
git --version
```

#### 2. Authenticate to Azure

```powershell
az login
az account show
az account set --subscription "YOUR_SUBSCRIPTION_ID"
```

#### 3. Clone & Navigate to Dev Environment

```powershell
git clone https://github.com/yogesdev99/Nextops-front-code.git
cd Nextops-front-code/nextops-infra/environments/dev
```

#### 4. Initialize, Format & Validate

> Uncomment the `backend "azurerm"` block in `provider.tf` with your lowercase storage account name to use remote state.

```powershell
terraform init
terraform fmt -recursive
terraform validate
```

#### 5. Plan & Apply

```powershell
terraform plan -var-file="terraform.tfvars" -out=tfplan
terraform apply tfplan
```

#### 6. Verify Deployment

Open `http://<PUBLIC_IP>` in your browser to confirm Nginx is running on `frontend-vm-Nextops-y`.

</details>

<details>
<summary><b>🧹 Destroy Infrastructure (Use Carefully)</b></summary>

```powershell
terraform destroy -var-file="terraform.tfvars"
```

> [!WARNING]
> This permanently destroys all Azure resources tracked in the active Terraform state. Double-check the execution plan before confirming.

</details>

### ✅ Deployment Verification Checklist

- [ ] Azure Resource Manager service connection (`yo_ser_con`) configured
- [ ] Remote backend storage account (`yogistorage1234`) & container (`ycontainer`) created
- [ ] `backend "azurerm"` block enabled in `nextops-infra/environments/dev/provider.tf`
- [ ] Azure DevOps `dev` Environment created (with optional approval gate)
- [ ] **Terraform** extension (Microsoft DevLabs) installed in Azure DevOps
- [ ] Pipeline stages `TerraformInit` → `TerraformPlan` → `TerraformApply` completed green

<p align="right"><a href="#top">⬆️ Back to top</a></p>

---

## 🛠️ Technologies Used

| Category | Technologies |
|---|---|
| **IaC & Cloud** | Terraform, Microsoft Azure, AzureRM Provider (`5.3.0`) |
| **CI/CD & SCM** | Azure DevOps Pipelines (`ubuntu-latest`), Git, GitHub, Azure Repos |
| **Compute & Web** | Ubuntu 22.04 LTS (`Standard_D2s_v5`), Nginx (`custom_data`), SSH |
| **Scripting** | PowerShell, Bash |
| **State Management** | Azure Blob Storage (`azurerm` remote backend) |

<p align="right"><a href="#top">⬆️ Back to top</a></p>

---

## 🔒 Security Checklist

- [ ] Move hardcoded `admin_password` values out of `terraform.tfvars` into **Azure Key Vault**, SSH keys, or Azure DevOps secret variables
- [ ] Remove committed `terraform.tfstate` / `terraform.tfstate.backup` files from Git history & add them to `.gitignore`
- [ ] Enable `backend "azurerm"` remote state before running multi-stage CI/CD pipelines
- [ ] Restrict NSG inbound TCP `22` (SSH) source range from `*` to trusted admin IPs
- [ ] Apply least-privilege RBAC roles to the `yo_ser_con` service connection
- [ ] Protect `prod` deployments with Azure DevOps Environment approval checks

> [!CAUTION]
> Local `terraform.tfstate` files can contain sensitive values in plain text. Always migrate state to a secured Azure Blob Storage backend and exclude `*.tfstate*` and `.terraform/` via `.gitignore`.

<p align="right"><a href="#top">⬆️ Back to top</a></p>

---

## 🔗 Related Repositories

| Repository | Platform | Description |
|---|---|---|
| [Nextops-front-code](https://github.com/yogesdev99/Nextops-front-code) | GitHub | Interactive project showcase, Terraform IaC & pipeline configs |
| [nextops-infra](https://dev.azure.com/Yogesh0080/PROJECTJOB/_git/nextops-infra) | Azure DevOps | Active Azure DevOps repository driving CI/CD pipelines |

---

## 👨‍💻 Author

<p align="center">
  <b>Yogesh Kumar</b><br />
  <sub>DevOps Engineer &bull; Microsoft Azure &bull; Terraform &bull; Azure DevOps &bull; CI/CD</sub>
</p>

<p align="center">
  <a href="https://github.com/yogesdev99">
    <img src="https://img.shields.io/badge/GitHub-yogesdev99-181717?style=for-the-badge&logo=github&logoColor=white" alt="GitHub" />
  </a>
  <a href="https://dev.azure.com/Yogesh0080/PROJECTJOB/_git/nextops-infra">
    <img src="https://img.shields.io/badge/Azure_DevOps-Yogesh0080-0078D7?style=for-the-badge&logo=azuredevops&logoColor=white" alt="Azure DevOps" />
  </a>
</p>

---

<p align="center">
  <b>⭐ If you found this project useful, please give it a star and share your feedback! ⭐</b>
</p>
