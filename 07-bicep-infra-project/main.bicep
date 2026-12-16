param location string
param vnet object
param storageAccountName string
param nsg object

var nsgAttachments = [
  {
    vnetName: vnet.name
    subnetName: vnet.subnets[0].name
    addressPrefix: vnet.subnets[0].addressPrefix
  }
  {
    vnetName: vnet.name
    subnetName: vnet.subnets[1].name
    addressPrefix: vnet.subnets[1].addressPrefix
  }
]


module devnet 'modules/network/vnet.bicep' = {
  name: 'dev-vnet'
  params: {
    name: vnet.name
    location: location
    addressPrefixes: vnet.addressPrefixes
    subnets: vnet.subnets
  }
}

module storage 'modules/storage/storageAccount.bicep' = {
  name: 'stazureinfrahub2026'
  params: {
    name: storageAccountName
    location: location
  }
}

module sharednsg 'modules/security/nsg.bicep' = {
  name: 'nsg-az104-shared-eus-01'
  params: {
    location: location
    name: nsg.name
    rules: nsg.rules
    attachments: nsgAttachments
  }
}
