# Azure Enterprise Identity & Governance

An enterprise Azure governance environment designed to demonstrate identity management, least-privilege access control, policy enforcement, infrastructure automation, and cloud cost management.

## Project Overview

This project simulates a company's migration to Microsoft Azure, where employees require controlled access to cloud resources based on their departmental responsibilities.

The environment implements centralized security controls to prevent unauthorized modifications, enforce organizational standards, and protect production infrastructure.

## Project Metrics

| Component                        | Implementation |
| -------------------------------- | -------------: |
| Fictional employees              |             24 |
| Security groups                  |              3 |
| Governed project resource groups |              2 |
| RBAC assignments                 |              4 |
| Azure Policy assignments         |              4 |
| Production resource locks        |              1 |
| Bicep-managed resources          |             12 |
| Monthly budget                   |            $10 |

## Technologies

- Microsoft Azure
- Microsoft Entra ID
- Azure CLI
- Azure Resource Manager
- Azure Bicep
- Azure Policy
- Azure RBAC
- Azure Cost Management
- Fish Shell
- JSON

## Architecture

```mermaid
flowchart TD
    subgraph Entra["Microsoft Entra ID"]
        D["8 Developers"] --> GD["SG-Developers"]
        I["8 IT Operations"] --> GI["SG-IT-Operations"]
        A["8 Auditors"] --> GA["SG-Auditors"]
    end

    subgraph Azure["Azure Subscription"]
        DEV["Development Resource Group"]
        PROD["Production Resource Group"]
        POLICY["Azure Policy"]
        LOCK["CanNotDelete Lock"]
        BUDGET["Monthly Budget"]

        POLICY --> DEV
        POLICY --> PROD
        LOCK --> PROD
    end

    GD -->|Contributor| DEV
    GD -->|Reader| PROD
    GI -->|Contributor| PROD
    GA -->|Subscription Reader| Azure
```

See the [architecture documentation](docs/architecture.md) for additional details.

## Security and Governance

### Identity and Access Management

Provisioned 24 fictional employees across three departments using Microsoft Entra ID. Implemented security groups and scoped RBAC assignments to enforce least-privilege access.

| Department    | Development      | Production       | Subscription |
| ------------- | ---------------- | ---------------- | ------------ |
| Developers    | Contributor      | Reader           | None         |
| IT Operations | None             | Contributor      | None         |
| Auditors      | Reader inherited | Reader inherited | Reader       |

### Policy Enforcement

Configured four subscription-level policy assignments:

- Restrict resource locations to East US and East US 2.
- Require the Department resource tag.
- Require the Environment resource tag.
- Restrict virtual machine sizes to Standard_B1s and Standard_B2s.

### Resource Protection

Implemented a CanNotDelete lock on the production resource group to prevent accidental deletion while permitting authorized resource modifications.

### Cost Management

Configured a $10 monthly subscription budget with actual spending notifications at 50%, 80%, and 100%.

Budget notifications provide spending visibility rather than a hard spending limit.

## Infrastructure as Code

Implemented modular Bicep templates to manage resource groups, policy assignments, RBAC assignments, resource locks, and budgets.

The infrastructure was successfully redeployed against the existing Azure environment without unexpected configuration changes.

## Identity Automation

Developed a Fish shell script using Azure CLI to:

- Validate the active Azure tenant.
- Discover or create security groups.
- Resolve explicitly authorized lab users.
- Check existing group memberships.
- Add missing memberships without creating duplicates.

Validation confirmed all 24 expected memberships in 26 seconds.

## Repository Structure

```text
azure-governance/
├── identity/
│   └── setup-groups.fish
├── infrastructure/
│   ├── main.bicep
│   ├── policies.bicep
│   ├── rbac.bicep
│   ├── locks.bicep
│   └── budget.bicep
├── parameters/
├── tests/
│   ├── vm-policy-test.bicep
│   └── validation-results.md
├── docs/
│   └── architecture.md
├── .gitignore
└── README.md
```

## Validation Results

| Validation                          | Result       |
| ----------------------------------- | ------------ |
| Identity membership verification    | 24/24        |
| Resource group access restrictions  | PASS         |
| Unauthorized resource modifications | DENIED       |
| Invalid resource location           | DENIED       |
| Missing required resource tags      | DENIED       |
| Prohibited VM SKU validation        | DENIED       |
| Compliant network deployment        | PASS         |
| Protected resource deletion         | DENIED       |
| Infrastructure What-If              | 12 unchanged |
| Final infrastructure deployment     | Succeeded    |

Detailed results are available in the [validation report](tests/validation-results.md).

## Deployment Workflow

Prerequisites include Azure CLI, Bicep, Fish shell, an Azure subscription, appropriate administrative permissions, and environment-specific configuration.

1. Authenticate to the intended Azure tenant.
2. Provision fictional users through Entra ID bulk import.
3. Configure and execute the identity automation script.
4. Configure the local Bicep parameter file with group IDs, role assignment IDs, and budget settings.
5. Preview and deploy the infrastructure.

```fish
cd infrastructure

az bicep build --file main.bicep

az deployment sub what-if \
    --name governance-preview \
    --location eastus \
    --parameters main.local.bicepparam

az deployment sub create \
    --name governance-deployment \
    --location eastus \
    --parameters main.local.bicepparam
```

## Known Limitations

- User creation remains a separate bulk-import process.
- Identity automation does not remove unexpected memberships.
- Budget email delivery has not been tested.
- VM SKU enforcement was tested through deployment validation without provisioning a live VM.
- Fresh-environment deployment has not been validated.

## Skills Demonstrated

- Cloud identity and access management
- Least-privilege security architecture
- Azure governance and compliance
- Infrastructure as Code
- CLI scripting and automation
- REST API integration
- Security validation and troubleshooting
- Cloud cost management

## Author

Jose Armando Santana

Computer Science Student | Cloud Infrastructure and Software Engineering

[GitHub Profile](https://github.com/ThePurpleOne855)
