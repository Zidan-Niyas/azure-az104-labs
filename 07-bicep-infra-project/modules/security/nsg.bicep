@description('Name of network security group')
param name string

@description('Location of NSG')
param location string

@description('Array of security rules')
param rules array

@description('Subnets to attach this nsg to')
param attachments array

resource nsg 'Microsoft.Network/networkSecurityGroups@2024-10-01'= { 
  name: name
  location: location
  properties: { 
    securityRules: [ 
      for rule in rules: rule
    ]
  }
}

@batchSize(1)
resource subnetAssoc 'Microsoft.Network/virtualNetworks/subnets@2025-09-01' = [
  for a in attachments: {
    name:'${a.vnetName}/${a.subnetName}'
    properties: {
      addressPrefix: a.addressPrefix
      networkSecurityGroup: {
        id: nsg.id
      }
    }
  }
]
