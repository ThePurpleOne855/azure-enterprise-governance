# Security and Governance Validation

## 1. Identity Management

| Test                             | Expected Result          | Status |
| -------------------------------- | ------------------------ | ------ |
| Employee provisioning            | 24 fictional users       | PASS   |
| Security group creation          | 3 security groups        | PASS   |
| Department membership            | 8 users per group        | PASS   |
| Identity script execution        | No duplicate memberships | PASS   |
| Existing membership verification | 24 memberships skipped   | PASS   |

Identity automation completed successfully in 26 seconds.

## 2. Role-Based Access Control

### Developer — Ethan Mitchell

| Test                            | Expected                   | Actual              | Status |
| ------------------------------- | -------------------------- | ------------------- | ------ |
| List accessible resource groups | Development and Production | Allowed             | PASS   |
| Modify Development tags         | Allowed                    | Allowed             | PASS   |
| Modify Production tags          | Denied                     | AuthorizationFailed | PASS   |
| Read Shared Services            | Denied                     | AuthorizationFailed | PASS   |

### IT Operations — James Carter

| Test                             | Expected        | Actual              | Status |
| -------------------------------- | --------------- | ------------------- | ------ |
| List accessible resource groups  | Production only | Production only     | PASS   |
| Modify Production tags           | Allowed         | Allowed             | PASS   |
| Modify Development tags          | Denied          | AuthorizationFailed | PASS   |
| Delete protected Production VNet | Denied          | ScopeLocked         | PASS   |

### Auditor — Daniel Foster

| Test                              | Expected | Actual              | Status |
| --------------------------------- | -------- | ------------------- | ------ |
| List subscription resource groups | Allowed  | Allowed             | PASS   |
| Read Production VNet              | Allowed  | Allowed             | PASS   |
| Modify Development tags           | Denied   | AuthorizationFailed | PASS   |
| Modify Production tags            | Denied   | AuthorizationFailed | PASS   |
| Modify Shared Services tags       | Denied   | AuthorizationFailed | PASS   |

## 3. Azure Policy Enforcement

| Test                           | Expected | Actual                    | Status |
| ------------------------------ | -------- | ------------------------- | ------ |
| Deploy VNet in West US         | Denied   | RequestDisallowedByPolicy | PASS   |
| Deploy without Department tag  | Denied   | RequestDisallowedByPolicy | PASS   |
| Deploy without Environment tag | Denied   | RequestDisallowedByPolicy | PASS   |
| Deploy compliant VNet          | Allowed  | Succeeded                 | PASS   |
| Validate prohibited VM SKU     | Denied   | RequestDisallowedByPolicy | PASS   |

The prohibited VM size was Standard_D2s_v3. VM policy enforcement was verified through ARM deployment validation without provisioning a live virtual machine.

## 4. Resource Protection and Cost Management

| Test                                    | Result         | Status |
| --------------------------------------- | -------------- | ------ |
| Production deletion protection          | CanNotDelete   | PASS   |
| Inherited resource lock                 | ScopeLocked    | PASS   |
| Development resource group tags         | Verified       | PASS   |
| Production resource group tags          | Verified       | PASS   |
| Monthly budget                          | $10            | PASS   |
| Actual spending notification thresholds | 50%, 80%, 100% | PASS   |

Budget configuration was verified through the Azure Resource Manager REST API.

## 5. Infrastructure as Code

| Component          | Resources | Status   |
| ------------------ | --------: | -------- |
| Resource groups    |         2 | PASS     |
| Policy assignments |         4 | PASS     |
| RBAC assignments   |         4 | PASS     |
| Resource locks     |         1 | PASS     |
| Monthly budget     |         1 | PASS     |
| **Total**          |    **12** | **PASS** |

Final deployment results:

- Bicep compilation: Successful
- ARM What-If: 12 resources unchanged
- Deployment status: Succeeded
- Deployment duration: 37 seconds
- Existing infrastructure configuration preserved

## Cleanup

Temporary test networks and RBAC test tags were removed. The production deletion lock was restored and verified following cleanup.

## Testing Limitations

- Actual budget email delivery was not tested.
- A compliant virtual machine was not provisioned.
- The initial IT Operations VNet creation attempt encountered an unregistered resource provider. An administrator subsequently registered the provider and created the test VNet.
- Identity automation was validated against existing memberships. Group creation and missing-membership branches were not independently exercised.
- Infrastructure deployment into a completely new environment was not tested.
- Budget alerts do not enforce a hard spending limit.
