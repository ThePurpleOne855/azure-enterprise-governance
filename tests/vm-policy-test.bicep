

param location string = 'eastus'
param vmSize string = 'Standard_D2s_v3'
param adminUsername string

@secure()
param adminPassword string

resource nic 'Microsoft.Network/networkInterfaces@2024-05-01' existing = {
  name: 'nic-policy-test'
}

resource vm 'Microsoft.Compute/virtualMachines@2024-07-01' = {
  name: 'vm-policy-test'
  location: location

  tags: {
    Department: 'Developers'
    Environment: 'Development'
  }

  properties: {
    hardwareProfile: {
      vmSize: vmSize
    }

    osProfile: {
      computerName: 'vm-policy-test'
      adminUsername: adminUsername
      adminPassword: adminPassword
    }

    storageProfile: {
      imageReference: {
        publisher: 'Canonical'
        offer: '0001-com-ubuntu-server-jammy'
        sku: '22_04-lts-gen2'
        version: 'latest'
      }

      osDisk: {
        createOption: 'FromImage'
      }
    }

    networkProfile: {
      networkInterfaces: [
        {
          id: nic.id
        }
      ]
    }
  }
}
