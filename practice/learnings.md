# Learnings from each test

## TEST-2

1. Dynamic group allocation based on user attributes requires --> a dynamic security group which required Entra ID P1 subscription
2. AzCopy needs to be used for bulk copy of blobs between storage accounts
3. Object replication between 2 storage accounts require --> versioning on both and change feed on source
4. Azure container in stances are for managing single containers, Azure Container Apps let you autoscale containers (even to 0) without using kubernetes services
5. For a subnet, 5 addresses are reserved by azure, so /28 will give 11 addresses (16-5)
6. IP Flow Verify tool tells us the allow or deny rules from NSGs
7. Even if a budget limit reaches for a subscription, only an alert is sent, for stopping additional resources from being created, you need to setup a dedicated action group
8. Traffic manager handles only DNS queries (eg:- if a client types in example.com, the Traffic Manager routes the request to the correct endpoint). The Application Gateway does the routing between backend pools (eg:- /api to one pool, /images to another pool etc.). Typically, a Traffic Manager routes to an Application Gateway which has the backend pools configured, so the Traffic Manager handles the DNS lookup, while the Application Gateway forwards the request to the correct backend pool.
9. Traffic manager is not needed if your application is only in one region, we can just point our domain directly at the Application Gateway
10. Change feed for a storage account logs every change that happens in it, this is needed for setting up object replication to another storage account.
