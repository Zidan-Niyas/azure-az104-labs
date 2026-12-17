@description('Bastion Host name')
param name string

@description('Location of Bastion Host')
param location string

@description('ID of the Bastion subnet')
param subnetID string

@description('ID of the public IP created for the Bastion Host')
param pubIpID string

resource bastion 'Microsoft.Network/bastionHosts@2025-09-01' = {
  name: name
  location: location
  sku: {name: 'Standard'}
  properties: {
    enableTunneling: true
    scaleUnits: 2
    ipConfigurations: [{
      name: 'Bastion-config'
      properties: {
        subnet: {id: subnetID}
        publicIPAddress: {id: pubIpID}
      }
    }]
  }
}
