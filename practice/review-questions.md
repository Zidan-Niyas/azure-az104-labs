# Topics that need review

## Got Wrong

1. [Identity] Users with department = Sales must be added to a group automatically. What do you need?

2. [Storage] You must copy 2 TB of blobs between storage accounts from a script. Which tool fits best? (azcopy, azure data box and azure file sync)

3. [Storage] You want to configure object replication between two storage accounts. What must be enabled? (versioning and changing feed on source?)

4. [Compute] A containerised HTTP API must scale to zero when idle, without managing Kubernetes. What should you use? (Azure Container Apps vs Azure Container Instances)

5. [Networking] How many IP addresses can you assign to resources in a /28 subnet? (azure reserves 5 addresses in each subnet)

6. [Networking] You need to find which NSG rule is blocking a specific connection to a VM. Which Network Watcher tool? (next hop vs ip flow verify)

## Confused between two (but got it right)

1. [Governance] A subscription's monthly budget reaches 100%. What happens to running VMs by default? (notification sent or new resources blocked?)
Budgets notify. Stopping resources needs automation triggered through an action group.

2. [Networking] Requests to /images and /video must go to different backend pools. What should you use? (application gateway vs azure traffic manager)

3. [Monitoring] Alert notifications must be suppressed every Sunday during maintenance, without editing alert rules. What should you use? (alert processing rule vs data collection rule)
