# Learnings from each test

## TEST-2

1. Dynamic group allocation based on user attributes requires --> a dynamic security group which required Entra ID P1 subscription
2. AzCopy needs to be used for bulk copy of blobs between storage accounts
3. Object replication between 2 storage accounts require --> versioning on both and change feed on source. Change feed is the log of the changes made to the blobs in the storage account, so only these changes need to be replicated accross to the other storage account.
4. Azure container in stances are for managing single containers, Azure Container Apps let you autoscale containers (even to 0) without using kubernetes services
5. For a subnet, 5 addresses are reserved by azure, so /28 will give 11 addresses (16-5)
6. IP Flow Verify tool tells us the allow or deny rules from NSGs
7. Even if a budget limit reaches for a subscription, only an alert is sent, for stopping additional resources from being created, you need to setup a dedicated action group
8. Traffic manager handles only DNS queries (eg:- if a client types in example.com, the Traffic Manager routes the request to the correct endpoint). The Application Gateway does the routing between backend pools (eg:- /api to one pool, /images to another pool etc.). Typically, a Traffic Manager routes to an Application Gateway which has the backend pools configured, so the Traffic Manager handles the DNS lookup, while the Application Gateway forwards the request to the correct backend pool.
9. Traffic manager is not needed if your application is only in one region, we can just point our domain directly at the Application Gateway
10. Change feed for a storage account logs every change that happens in it, this is needed for setting up object replication to another storage account.

## Test-3

1. A Dynamic Group is a group that has users added and removed automatically based on some rule that has been setup
2. If an admin wants to add a user to a group that has a dynamic membership rule, but the user does not match the rule, then the rule must be modified to match the user, the user can't be added manually to that group, because the membership is determined completely by the rule.
3. For a user outside your tenant (account) to access your resources, you need to invite them as a B2B guest user
4. Consider you have an App Service App (Azure App Service) and you want to access a private VM in a VNet, for this you need to use "VNet Integration". This is only for outbound access to a private resource through a VNet
5. The Network Watcher tool "Next Hop" shows us the traffic route (eg:- a VM cannot reach an on-premises network, and you suspect a wrong route to be causing this, then you check using Next Hop tool)
6. Hub and Spoke network design is used to setup a central Vnet (Hub) that has a shared service (like a VPN Gateway) and the VMs (Spokes) connect via the Hub through peering.
7. For spoke Vnets to use the VPN Gateway in a peered hub VNet, the settings required are:
    allow gateway transit --> on the hub
    use remote gateways --> on the spoke
8. For a file server to hold its frequently-used files locally, and keep the rest on Azure, "Azure File Sync with cloud tiering" needs to be setup

## Test-4

1. Standard Load Balancers only forward the traffic, the IP will be of the client itself, not the Load Balancer's when it reaches the VM that sits behind the LB. So, for resolving client requests from the internet via the LB, the NSG rule of the VM needs to allow web traffic, otherwise the request is blocked.
2. A Standard Load Balancer works at layer 4 (TCP/UDP), so it routes based on IP or port
3. An Application Gateway works at layer 7 (HTTP/HTTPS), so it routes based on the URL path or hostname
4. DNS Record types:
    A record: name -> IP address
    Alias A record(only for public zones): name -> azure resource (eg:- pip resource)
    CNAME: name -> another name
    NS: domain name -> nameserver for dns lookup
5. The apex is the root domain (eg:- azurehub.com, whereas <www.azurehub.com> or api.azurehub.com are subdomains). The apex needs to have NS and SOA records, and a CNAME can't sit alongside other records (by default), so we cant't put a CNAME on the apex. So if we want the apex (root domain) to point at an azure resource (Eg:- Traffic Manager), we need to use an Alias A record.
6. For setting up cloud-init in a running VM Scale Set, we should update the custom data or template (cloud-init script) for the scale set, then update the instances and reimage them. Reimaging means giving each VM a fresh OS Disk.
7. Remediation Task: if we setup a Modify Policy but existing resources dont have this modification done, a remediation task fixes these existing resources and makes them compliant. "Audit" and "Deny" can't be remediated, so these need to be fixed by hand.
8. A remediation task needs a managed identity on the policy assignment with the required role assignments, so that the remediation can be done
