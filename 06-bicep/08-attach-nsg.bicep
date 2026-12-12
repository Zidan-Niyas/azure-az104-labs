resource nsg 'Microsoft.Network/networkSecurityGroups@2026-03-01' existing = {
  name: 'nsg-az104-shared-eus-01'
}

resource vnet 'Microsoft.Network/virtualNetworks@2026-03-01' existing = {
  name: 'vnet-staging-eus-01'
}

resource websSubnet 'Microsoft.Network/virtualNetworks/subnets@2026-03-01' = {
  parent: vnet
  name: 'snet-staging-eus-web-01'
  properties: {
    addressPrefix: '10.0.0.0/24'
    networkSecurityGroup: {
      id: nsg.id
    }
  }
}

resource dbSubnet 'Microsoft.Network/virtualNetworks/subnets@2026-03-01' = {
  parent: vnet
  name: 'snet-staging-eus-db-01'
  properties: {
    addressPrefix: '10.0.1.0/24'
    networkSecurityGroup: {
      id: nsg.id
    }
  }
}
