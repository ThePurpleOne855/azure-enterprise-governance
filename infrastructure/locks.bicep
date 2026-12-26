targetScope = 'resourceGroup'

param lockName string
param lockLevel string

resource resourceLock 'Microsoft.Authorization/locks@2020-05-01' = {
  name: lockName
  properties: {
    level: lockLevel
  }
}
