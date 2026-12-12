resource pip 'Microsoft.Network/publicIPAddresses@2026-03-01' = {
  name: 'pip-web-staging-eus-01'
  location: resourceGroup().location
  sku: { name: 'Standard' }
  properties: { publicIPAllocationMethod: 'Static' }
}
