## Day 3: Networking

**Problem.** Build a hub and two spokes. A web VM lives in one spoke and a database VM in the other. Traffic between them must pass through a Linux VM in the hub acting as a router. Only the web tier may reach the database port, and rules must not mention IP addresses for the web servers. A storage account must be reachable only by a private address, using its normal hostname.

**Constraints**

- No public IPs on the database or router VMs.
- Do not deploy Azure Firewall, a VPN gateway or Bastion, to keep costs down. Read about them instead.
- New virtual networks may have no default outbound internet access. Work out how your VMs will install packages.

**Verification**

- [X] Web reaches the database port. A third VM or another port is refused.
- [X] Next hop from the web VM to the database shows your router’s IP.
- [X] Stopping the router VM breaks spoke-to-spoke traffic.
- [X] IP flow verify names the NSG rule that blocks a denied connection.
- [X] From a VM, `nslookup` of the storage hostname returns a private IP.
- [X] Public access to the storage account is refused.

**Explain back:** Why is peering not enough between spokes? What did IP forwarding do, and where did you set it? How would a service endpoint have differed?
- Peering needs to be setup for the hub as well, because the traffic flows through the hub 
- IP forwarding allows the web tier to access the db tier via the hub, when IP forwarding is enabled on the hub NIC
- For the storage account, a service endpoint would be public, while the requirement is for a private address. Therefore, a private endpoint is needed here