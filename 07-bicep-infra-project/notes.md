# Project Notes

## Private DNS Zones

- We can link a Vnet to a private dns zone with a specific DNS name (eg: azureinfrahub.com), so that the resources in that Vnet resolves their DNS via this.
- Eg:- If we link vnet-dev-eus with the private DNS zone azureinfrahub.com, and add the VM's recordsets to this private DNS zones, once we try to access the VM via, vm-dev-web-1.azureinfrahub.com, it gets resolved using this private DNS zone
- Also, if we add the internal load balancer IP to this private DNS zone with no additional name, when we try to access azureinfrahub.com, it gets resolved to the ILB and we get the VMs in the ILB's backend pool.
- So, now we essentially have a private DNS zone where we can access our resources via our own personal DNS resolver

## Service Endpoints

- For a VM in a private VNet to access the storage account (public), it won't be possible as the VM doesnt have a public IP
- So we setup a public service endpoint for the subnet of the VM, which allows the VM to access the storage account via the azure backbone network
- It essentially gives the VM a public endpoint via which it can access the storage account

## How to setup a service endpoint

- For a VNet, we can add a service endpoint for a specific service (eg: Micrososft.Storage) for a specific subnet
- Then, in the storage account, networking section, configure the public access settings to allow traffic from the subnet with the storage service endpoint
- So now, all resources in that subnet will able to connect to the storage service via the service endpoint (ie; via the azure backbone network)

## Service Endpoint Policies

- When we setup a Service Endpoint (eg: storage service endpoint) for a subnet, the subnet now has access to all storage services
- If we want to restrict this to a specific storage account (if we have multiple storage accounts and we want to give access to only a specific storage account), we can add a "service endpoint policy" with the required storage account.
- Now the the resources in the subnet will have access to the storage accounts that have been specified in the service endpoint policy
- This can be setup for all types of service endpoints

## Private Service Endpoint

- A storage account isn't part of a VNet
- If we want to bring this storage service into a private network (make it feel that way), we can setup a private service endpoint for the storage account
- This will create a network interface card for the storage account with a dedicated private IP address (also a private DNS zone is setup automatically)
- So now, even if all public outbound access is cut from the VMs, these VMs can connect to the storage account outside their network via the storage account's private service endpoint (this essentially feels like bringing the storage account into the private network)

## Encryption Scopes and Azure Storage Service Encryption

- If we want to encrypt the data in an Azure blob storage, using an encryption in the Azure Key Vault, we can use encryption scopes
- By default, we can't assign an encryption scope to a storage account
- So, we need to first assign an identity to the storage account
- Then add "Key Vault Crypto Service Encryption User" to the storage account identity from the key vault Access Control (IAM) configurations
- Then create the encryption key in the key vault
- Then, we can create an "encryption scope" in the storage account using the created key in the key vault
- Now, when creating blob containers in the storage account, we can go to advanced and select the encryption scope for encrypting the data in the container using the encryption key from the azure key vault
