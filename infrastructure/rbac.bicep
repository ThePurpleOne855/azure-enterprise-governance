targetScope = 'resourceGroup'

param assignments array

resource roleAssignments 'Microsoft.Authorization/roleAssignments@2022-04-01' = [for assignment in assignments: {
  name: assignment.assignmentId
  properties: {
    principalId: assignment.principalId
    principalType: 'Group'
    roleDefinitionId: subscriptionResourceId(
      'Microsoft.Authorization/roleDefinitions',
      assignment.roleId
    )
  }
}]
