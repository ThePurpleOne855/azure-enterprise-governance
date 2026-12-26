# Enterprise Azure Governance Architecture

## Architecture Overview

The environment simulates an enterprise Azure deployment with three departments, 24 fictional employees, centralized identity management, least-privilege access, resource governance, and cost monitoring.

```mermaid
flowchart TD
    subgraph Entra["Microsoft Entra ID"]
        D["8 Developers"] --> GD["SG-Developers"]
        I["8 IT Operations"] --> GI["SG-IT-Operations"]
        A["8 Auditors"] --> GA["SG-Auditors"]
    end

    subgraph Azure["Azure Subscription"]
        DEV["rg-development"]
        PROD["rg-production"]
        LOCK["CanNotDelete Lock"]
        POLICY["4 Azure Policy Assignments"]
        BUDGET["$10 Monthly Budget"]

        LOCK --> PROD
        POLICY --> DEV
        POLICY --> PROD
    end

    GD -->|Contributor| DEV
    GD -->|Reader| PROD
    GI -->|Contributor| PROD
    GA -->|Reader| Azure
```

## Access Control Matrix

| Security Group   | Development      | Production       | Subscription |
| ---------------- | ---------------- | ---------------- | ------------ |
| SG-Developers    | Contributor      | Reader           | None         |
| SG-IT-Operations | None             | Contributor      | None         |
| SG-Auditors      | Reader inherited | Reader inherited | Reader       |

## Governance Controls

- Allowed regions: East US and East US 2.
- Required resource tags: Department and Environment.
- Allowed virtual machine sizes: Standard_B1s and Standard_B2s.
- Production resource group protected by a CanNotDelete lock.
- Monthly budget of $10 with actual spending alerts at 50%, 80%, and 100%.

## Automation

Azure infrastructure is managed through modular Bicep templates. Microsoft Entra security groups and expected memberships are managed through an idempotent Fish script using Azure CLI.

## Design Principles

- Least-privilege access
- Separation of duties
- Centralized policy enforcement
- Infrastructure as Code
- Resource lifecycle protection
- Cost monitoring

## Known Limitations

- User provisioning is performed separately through CSV bulk import.
- Identity automation ensures expected memberships but does not remove unexpected memberships.
- Budget notifications are configured but actual email delivery has not been tested.
- Virtual machine SKU denial was tested through deployment validation rather than live VM provisioning.
- Infrastructure redeployment was validated against the existing environment, not a fresh tenant.
