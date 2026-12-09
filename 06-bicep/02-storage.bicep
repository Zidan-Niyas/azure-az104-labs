resource sa 'Microsoft.Storage/storageAccounts@2021-09-01' = {
  name: 'stdeveus20022026'
  location: 'eastus'
  sku: {
    name: 'Standard_LRS'
  }
  kind: 'StorageV2'
}
