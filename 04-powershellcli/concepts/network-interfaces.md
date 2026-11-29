# Network Interfaces

## Doubt
- Can an NIC(Network Interface Card) be connected onto subnets?
- Clarification:
    - A NIC is attached to a VM
    - The NIC's IP configuration is assigned an address from a subnet
    - This determines where the VM connects within the VNet
    - So, when creating an NIC, we specify the subnet and when creating the VM we attach this NIC
- Additional Info:
    - A VM can have multiple NICs
        - this allows a VM to communicate between different subnets (if each NIC is assigned an IP config from different subnets)
    - An NIC can have multiple IP configurations
        - multiple IP configurations from the "same subnet" can be attached on an NIC
