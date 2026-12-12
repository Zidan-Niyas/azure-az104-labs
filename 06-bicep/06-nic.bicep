resource pip 'Microsoft.Network/publicIPAddresses@2026-03-01' existing = {
  name: 'pip-web-staging-eus-01'
}

resource vnet 'Microsoft.Network/virtualNetworks@2026-03-01' existing = {
  name: 'vnet-staging-eus-01'
}

resource subnet 'Microsoft.Network/virtualNetworks/subnets@2026-03-01' existing = {
  parent: vnet
  name: 'snet-staging-eus-web-01'
}

resource nic 'Microsoft.Network/networkInterfaces@2026-03-01' = {
  name: 'nic-web-staging-eus-01'
  location: resourceGroup().location
  properties: {
    ipConfigurations: [
      {
        name: 'ipconfig-web-staging-eus-01'
        properties: {
          privateIPAllocationMethod: 'Dynamic'
          publicIPAddress: {
            id: pip.id
          }
          subnet: {
            id: subnet.id
          }
        }
      }
    ]
  }
}
