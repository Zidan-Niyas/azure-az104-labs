@description('Size of the VM')
param vmSize string

@description('Location of the windows VM')
param location string

@description('Administrator password for the windows VM')
param adminUsername string

@secure()
@description('Admin password (from keyvault)')
param adminPassword string

@description('Count of the number of VMs')
param count int

@description('Base name for the VMs and NICs (eg: dev-web)')
param baseName string

@description('Target Subnet resource ID for attaching the NIC')
param subnetID string


var indexes = [for i in range(1,count):i]
var vmNames = [for index in indexes:'vm-${baseName}-${index}']
var nicNames = [for index in indexes:'nic-${baseName}-${index}']


resource nics 'Microsoft.Network/networkInterfaces@2025-09-01' = [for (nicName,i) in nicNames:{
  name: nicName
  location: location
  properties: {
     ipConfigurations: [
      {
        name: 'ipconfig-01'
        properties: {
          privateIPAllocationMethod: 'Dynamic'
          subnet: {id: subnetID}
        }
      }
    ]
  }
}]


resource vm 'Microsoft.Compute/virtualMachines@2026-04-01' = [for (vmName,i) in vmNames :{
  name: vmName
  location: location
  properties: {
    hardwareProfile: {
      vmSize: vmSize
    }
    
    osProfile: {
      computerName: vmName
      adminUsername: adminUsername
      adminPassword: adminPassword
      linuxConfiguration: {disablePasswordAuthentication: false}
    }

    storageProfile: {
      imageReference: {
        publisher: 'Canonical'
        offer:     'ubuntu-24_04-lts'
        sku:       'server'
        version:   'latest'
      }
    }

    networkProfile: {
      networkInterfaces:[ {
        id: nics[i].id
        properties: { primary: true }
      }]
    }
  }
}] 

