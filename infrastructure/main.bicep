param developersGroupId string
param itOperationsGroupId string
param auditorsGroupId string

param developersDevAssignmentId string
param developersProdAssignmentId string
param itOperationsAssignmentId string
param auditorsAssignmentId string

param budgetContactEmail string
param budgetStartDate string
param budgetEndDate string

var contributorRoleId = 'b24988ac-6180-42a0-ab88-20f7382dd24c'
var readerRoleId = 'acdd72a7-3385-48ef-bd42-f606fba81ae7'

targetScope = 'subscription'

param location string = 'eastus'

resource development 'Microsoft.Resources/resourceGroups@2024-03-01' = {
  name: 'rg-development'
  location: location
  tags: {
    Environment: 'Development'
    Department: 'Developers'
    Project: 'EnterpriseGovernance'
    Criticality: 'Low'
  }
}

resource production 'Microsoft.Resources/resourceGroups@2024-03-01' = {
  name: 'rg-production'
  location: location
  tags: {
    Environment: 'Production'
    Department: 'IT Operations'
    Project: 'EnterpriseGovernance'
    Criticality: 'High'
  }
}

module policies './policies.bicep' = {
  name: 'governance-policies'
  params: {
    allowedLocations: [
      'eastus'
      'eastus2'
    ]
  }
}
module developmentRbac './rbac.bicep' = {
  name: 'development-rbac'
  scope: development
  params: {
    assignments: [
      {
        assignmentId: developersDevAssignmentId
        principalId: developersGroupId
        roleId: contributorRoleId
      }
    ]
  }
}

module productionRbac './rbac.bicep' = {
  name: 'production-rbac'
  scope: production
  params: {
    assignments: [
      {
        assignmentId: developersProdAssignmentId
        principalId: developersGroupId
        roleId: readerRoleId
      }
      {
        assignmentId: itOperationsAssignmentId
        principalId: itOperationsGroupId
        roleId: contributorRoleId
      }
    ]
  }
}

resource auditorsRbac 'Microsoft.Authorization/roleAssignments@2022-04-01' = {
  name: auditorsAssignmentId
  properties: {
    principalId: auditorsGroupId
    principalType: 'Group'
    roleDefinitionId: subscriptionResourceId(
      'Microsoft.Authorization/roleDefinitions',
      readerRoleId
    )
  }
}

module productionLock './locks.bicep' = {
  name: 'production-lock'
  scope: production
  params: {
    lockName: 'production-delete-protection'
    lockLevel: 'CanNotDelete'
  }
}

module budget './budget.bicep' = {
  name: 'governance-budget'
  params: {
    budgetName: 'enterprise-monthly-budget'
    amount: 10
    contactEmail: budgetContactEmail
    startDate: budgetStartDate
    endDate: budgetEndDate
  }
}
