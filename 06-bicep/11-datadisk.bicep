@description('Name of the virtual machine')
param vmName string

@description('Admin username for the virtual machine')
param adminUsername string 

@secure()
@description('Admin password for the virtual machine')
param adminPassword string


resource nic 'Microsoft.Network/networkInterfaces@2024-10-01' existing = { 
  name: 'nic-web-staging-eus-01'
}

resource sa 'Microsoft.Storage/storageAccounts@2025-01-01' existing = {
  name : 'stdeveus20022026'
}

resource avset 'Microsoft.Compute/availabilitySets@2024-11-01' = {
  name: 'avset-staging-eus-web-01'
  location: resourceGroup().location
  sku : { name: 'Aligned' }
  properties: {
    platformFaultDomainCount: 2
    platformUpdateDomainCount: 5
  }
}

resource datadisk 'Microsoft.Compute/disks@2026-03-02' = {
  name: 'datadisk-vm-staging-eus-web-01'
  location: resourceGroup().location
  sku: { name: 'Standard_LRS' }
  properties: {
    creationData: {
      createOption: 'Empty'
    }
    diskSizeGB: 16
  }
}

var bootDiagBlobEndpoint = sa.properties.primaryEndpoints.blob

resource vm 'Microsoft.Compute/virtualMachines@2024-11-01' = { 
  name: vmName
  location: resourceGroup().location
  properties: {
    hardwareProfile: {
      vmSize: 'Standard_F1als_v7'
    }

    availabilitySet: {
      id: avset.id
    }

    osProfile: {
      computerName: vmName
      adminUsername: adminUsername
      adminPassword: adminPassword
      linuxConfiguration: {
        disablePasswordAuthentication: false
      }
    }

    storageProfile: {
      imageReference: {
        publisher: 'Canonical'
        offer: 'ubuntu-24_04-lts'   
        sku: 'server'
        version: 'latest'
      }

      osDisk: {
        name: 'osdisk-vm-staging-eus-web-01'
        caching: 'ReadWrite'
        createOption: 'FromImage'
        managedDisk: {
          storageAccountType: 'Standard_LRS'
        }
      }

      dataDisks: [{
        lun: 0
        name: datadisk.name
        createOption: 'Attach'
        managedDisk: {
          id: datadisk.id
        }
      }]
    }

    networkProfile: { 
       networkInterfaces: [ {
        id:nic.id
       }]
    }

    diagnosticsProfile: { 
      bootDiagnostics: {
        enabled:true
        storageUri:bootDiagBlobEndpoint
      }
    }
  }
}
