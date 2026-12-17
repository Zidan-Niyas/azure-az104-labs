@description('Public IP Name')
param name string

@description('Location of the public IP')
param location string

@description('Sku - needs to be Standard for Bastion')
param sku string = 'Standard'

@description('Allocation method - needs to be Static for Bastion')
param allocation string = 'Static'

resource pip 'Microsoft.Network/publicIPAddresses@2026-03-01' = {
  name: name
  location: location
  sku: { name: sku }
  properties: { publicIPAllocationMethod: allocation }
}

output publicIPID string = pip.id
