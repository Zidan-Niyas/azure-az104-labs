@description('The name of the virtual network.')
param name string

@description('The location of the virtual network.')
param location string

@description('The address prefix for the virtual network.')
param addressPrefixes array

@description('The list of subnets for the virtual network.')
param subnets array


resource vnet 'Microsoft.Network/virtualNetworks@2026-03-01' = {
  name: name
  location: location
  properties: {
    addressSpace: {addressPrefixes: addressPrefixes}
    subnets: [
      for subnet in subnets: {
        name: subnet.name
        properties: {
          addressPrefix: subnet.addressPrefix
          }
      }
    ]
  }
}

output subnetID array = [
  for s in subnets: {
    name: s.name
    id: resourceId('Microsoft.Network/virtualNetworks/subnets', name, s.name)
  }
]

output vnetID string = vnet.id
