# Learnings from the Networking Lab

- For a true Hub-and-Spoke setup, we need separate VNets for each with Vnet peering setup

## 3 Subnet Hub-and-Spoke setup
- We need to use route tables
- 1 route table with a route for web-to-db with hub-vm ip as the next hop address
- 1 route table with a route for db-to-web with hub-vm ip as the next hop address
- IP forwarding enabled on the hub-vm NIC
- "sudo sysctl -w net.ipv4.ip_forward=1" on the hub-vm
- Now, if we ping the db-vm from the web-vm, it goes through hub, this can be checked from the hub-vm : "sudo tcpdump -ni any icmp"
- Right now the hub forwards everything. Suppose web should reach db only on port 3306, and you want to enforce that on the hub VM, not with an NSG?
    - using iptables command in the terminal of the hub-vm to set the FORWARD rule to the db port 3306

## 3 Vnet Hub-and-Spoke setup (actual requirement)