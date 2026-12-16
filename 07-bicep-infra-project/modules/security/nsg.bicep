@description('Name of network security group')
param name string

@description('Location of NSG')
param location string

@description('Array of security rules')
param rules array

resource nsg 'Microsoft.Network/networkSecurityGroups@2024-10-01'={ 
  name: name
  location: location
  properties: { 
    securityRules: [ 
      for rule in rules: rule
    ]
  }
}
