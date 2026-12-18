@description('URI to the script file (e.g., SAS URL from Storage or a raw GitHub URL)')
param scriptUri string

@secure()
@description('Command to execute on the VM after the file is downloaded')
param scriptCommand string = 'powershell -ExecutionPolicy Bypass -File .\\setup-iis.ps1'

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

@description('ID of the Internal LB backend pool for adding the NIC to the backend pool of the LB')
param backendPoolID string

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
          loadBalancerBackendAddressPools: [
            {id: backendPoolID}
          ]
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
    }

    storageProfile: {
      imageReference: {
        publisher: 'MicrosoftWindowsServer'
        offer:     'WindowsServer'
        sku:       '2022-datacenter-g2'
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


resource vmCse 'Microsoft.Compute/virtualMachines/extensions@2023-09-01' = [
  for i in range(0, length(vmNames)): {
    name: 'cse-init'                      
    location: location
    parent: vm[i]                        
    properties: {
      publisher: 'Microsoft.Compute'
      type: 'CustomScriptExtension'
      typeHandlerVersion: '1.10'
      autoUpgradeMinorVersion: true
      settings: {
        fileUris: [
          scriptUri                       
        ]
      }
      protectedSettings: {
        commandToExecute: scriptCommand   
      }
    }
  }
]
