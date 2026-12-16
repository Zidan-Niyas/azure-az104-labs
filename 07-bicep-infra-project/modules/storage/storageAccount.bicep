@description('Name of the storage account')
param name string

@description('Location of the storage account')
param location string


resource sa 'Microsoft.Storage/storageAccounts@2026-09-01' = {
  name: name
  location: location
  sku: {
    name: 'Standard_LRS'
  }
  kind: 'StorageV2'
}
