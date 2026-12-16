param location string
param vnet object
param storageAccountName string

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
