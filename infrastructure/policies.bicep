targetScope = 'subscription'

param allowedLocations array = [
  'eastus'
  'eastus2'
]



resource departmentTagPolicy 'Microsoft.Authorization/policyAssignments@2024-04-01' = {
  name: 'require-department-tag'
  properties: {
    policyDefinitionId: '/providers/Microsoft.Authorization/policyDefinitions/871b6d14-10aa-478d-b590-94f262ecfa99'
    definitionVersion: '1.*.*'
    enforcementMode: 'Default'
    parameters: {
      tagName: {
        value: 'Department'
      }
    }
  }
}

resource environmentTagPolicy 'Microsoft.Authorization/policyAssignments@2024-04-01' = {
  name: 'require-environment-tag'
  properties: {
    policyDefinitionId: '/providers/Microsoft.Authorization/policyDefinitions/871b6d14-10aa-478d-b590-94f262ecfa99'
    definitionVersion: '1.*.*'
    enforcementMode: 'Default'
    parameters: {
      tagName: {
        value: 'Environment'
      }
    }
  }
}

resource allowedVmSizesPolicy 'Microsoft.Authorization/policyAssignments@2024-04-01' = {
  name: 'allowed-vm-sizes'
  properties: {
    policyDefinitionId: '/providers/Microsoft.Authorization/policyDefinitions/cccc23c7-8427-4f53-ad12-b6a63eb452b3'
    definitionVersion: '1.*.*'
    enforcementMode: 'Default'
    parameters: {
      listOfAllowedSKUs: {
        value: [
          'Standard_B1s'
          'Standard_B2s'
        ]
      }
    }
  }
}

resource allowedLocationsPolicy 'Microsoft.Authorization/policyAssignments@2024-04-01' = {
  name: 'allowed-locations'
  properties: {
    policyDefinitionId: '/providers/Microsoft.Authorization/policyDefinitions/e56962a6-4747-49cd-b67b-bf8b01975c4c'
    definitionVersion: '1.*.*'
    enforcementMode: 'Default'
    parameters: {
      listOfAllowedLocations: {
        value: allowedLocations
      }
      effect: {
        value: 'Deny'
      }
    }
  }
}
