# Questions that have been reviewed after getting it wrong

## Test - 1

1. [Governance] A storage account has a ReadOnly lock. A user with the Contributor role tries to view its access keys and fails. Why?

2. [Storage] Data must survive both a zone failure and a region outage, and be readable from the secondary region without a failover. Which redundancy should you choose? (What is RA-GZRS)

3. [Storage] You will give a partner SAS access to a container. You must be able to revoke it later without rotating account keys. What should you use?

4. [Storage] Blobs are read about once a year, are kept for at least 120 days, and must be available immediately. Which access tier is cheapest to store them in while meeting this?

5. [Compute] You want to resize a running VM, but the required size is not listed, although the region offers it. What should you do first?

6. [Compute] An App Service app needs a staging deployment slot for swap-based releases. What is the lowest-priced plan tier that supports this?

7. [Compute] RG1 contains storage1. You deploy a Bicep file that defines only VNet1 to RG1 using Complete mode. What is the result? (What is complete mode?)

8. [Networking] VMs must reach a storage account through a private IP address from your VNet's address space. What should you configure?

9. [Networking] Only Subnet1 should access a storage account. A private IP is not needed, and there must be no extra cost. What should you use?

## Test - 2

1. [Identity] Users with department = Sales must be added to a group automatically. What do you need?

2. [Storage] You must copy 2 TB of blobs between storage accounts from a script. Which tool fits best? (azcopy, azure data box and azure file sync)

3. [Storage] You want to configure object replication between two storage accounts. What must be enabled? (versioning and changing feed on source?)

4. [Compute] A containerised HTTP API must scale to zero when idle, without managing Kubernetes. What should you use? (Azure Container Apps vs Azure Container Instances)

5. [Networking] How many IP addresses can you assign to resources in a /28 subnet? (azure reserves 5 addresses in each subnet)

6. [Networking] You need to find which NSG rule is blocking a specific connection to a VM. Which Network Watcher tool? (next hop vs ip flow verify)

## Test - 3

1. [Identity] A group has a dynamic membership rule. An admin wants to add one extra user who does not match it. What should they do?

2. [Identity] A consultant from another company needs access to your resources using their own work account. What should you do?

3. [Compute] An App Service app must make outbound calls to a private VM in a VNet. What should you configure?

4. [Networking] A VM cannot reach an on-premises network. You suspect a wrong route. Which Network Watcher tool checks this?

5. [Networking] Spoke VNets must use the VPN gateway in a peered hub VNet. Which peering settings are needed?

## Test - 4

1. Health probes pass, but internet clients can't reach the web tier through the Standard Load Balancer. What is most likely missing?

2. What record should point the apex tailspin.example at Traffic Manager? (what is apex?, Difference between CNAME, alias A, plain A record and NS Record)

3. You change the cloud-init script in the scale set model. Existing instances must get the new setup. What should you do? (what is reimaging a vm?)

4. A Modify policy adds a tag to new resources, but existing ones lack it. What should you do? (remediation task)
