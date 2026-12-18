param location string
param vnet object
param storageAccountName string
param nsg object
param winWebVMConfig object
param bastion object
param ilb object
param linuxVMConfig object
param testvnet object
param localVnetName string
param remoteVnetName string

@secure()
param winWebVMAdminPassword string

@secure()
param linuxVMAdminPassword string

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
  {
    vnetName: testvnet.name
    subnetName: testvnet.subnets[0].name
    addressPrefix: testvnet.subnets[0].addressPrefix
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
  dependsOn:[devnet]
}

module internalLB 'modules/network/internalLB.bicep' = {
  name: 'internal-LB'
  params: {
    lbName: ilb.lbname
    location: location
    subnetId: devnet.outputs.subnetID[0].id
  }
}

module windowsWebVM 'modules/compute/windowsVm.bicep' = {
  name: 'win-web-vm'
  params: {
    location: location
    vmSize: winWebVMConfig.vmSize
    count: winWebVMConfig.count
    baseName: winWebVMConfig.baseName
    adminUsername: winWebVMConfig.adminUsername
    adminPassword: winWebVMAdminPassword
    subnetID: devnet.outputs.subnetID[0].id
    scriptUrl: winWebVMConfig.scriptUrl
    scriptCommand: 'powershell -ExecutionPolicy Bypass -File .\\setup-iis.ps1'
    backendPoolID: internalLB.outputs.backendPoolId
  }
  dependsOn: [sharednsg]
}

module bastionPubIP 'modules/network/publicIp.bicep' = {
  name: 'bastion-public-ip'
  params: {
    location: location
    name: bastion.pipName
    sku: 'Standard'
    allocation: 'Static'
  }
}

module bastionHost 'modules/security/bastion.bicep' = {
  name: 'bastion-host'
  params: {
    name: bastion.name
    location: location
    pubIpID: bastionPubIP.outputs.publicIPID
    subnetID: devnet.outputs.subnetID[2].id
  }
  dependsOn: [sharednsg]
}

module testnet 'modules/network/vnet.bicep' = {
  name: 'test-vnet'
  params: {
    name: testvnet.name
    location: location
    addressPrefixes: testvnet.addressPrefixes
    subnets: testvnet.subnets
  }
}

module linuxVM 'modules/compute/linuxVm.bicep' = {
  name: 'linux-test-vm'
  params: {
    location: location
    vmSize: linuxVMConfig.vmSize
    count: linuxVMConfig.count
    baseName: linuxVMConfig.baseName
    adminUsername: linuxVMConfig.adminUsername
    adminPassword: linuxVMAdminPassword
    subnetID: testnet.outputs.subnetID[0].id
  }
  dependsOn: [sharednsg]
}

module vnetPeering 'modules/network/vnetpeering.bicep' = {
  name: 'vnet-peering-dev-to-test'
  params: {
    localVnetName: localVnetName
    remoteVnetName: remoteVnetName
    localVnetId: devnet.outputs.vnetID
    remoteVnetId: testnet.outputs.vnetID
  }
}
