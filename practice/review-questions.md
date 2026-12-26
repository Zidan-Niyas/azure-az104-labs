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

## Learnings from each test

### TEST-2

1. Dynamic group allocation based on user attributes requires --> a dynamic security group which required Entra ID P1 subscription
2. AzCopy needs to be used for bulk copy of blobs between storage accounts
3. Object replication between 2 storage accounts require --> versioning on both and change feed on source
4. Azure container in stances are for managing single containers, Azure Container Apps let you autoscale containers (even to 0) without using kubernetes services
5. For a subnet, 5 addresses are reserved by azure, so /28 will give 11 addresses (16-5)
6. IP Flow Verify tool tells us the allow or deny rules from NSGs
7. Even if a budget limit reaches for a subscription, only an alert is sent, for stopping additional resources from being created, you need to setup a dedicated action group
8. Traffic manager handles only DNS queries (eg:- if a client types in example.com, the Traffic Manager routes the request to the correct endpoint). The Application Gateway does the routing between backend pools (eg:- /api to one pool, /images to another pool etc.). Typically, a Traffic Manager routes to an Application Gateway which has the backend pools configured, so the Traffic Manager handles the DNS lookup, while the Application Gateway forwards the request to the correct backend pool.
9. Traffic manager is not needed if your application is only in one region, we can just point our domain directly at the Application Gateway
