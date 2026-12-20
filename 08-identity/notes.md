# Identity and Governance Notes

## Control Plane v/s Data Plane:

### Definition
- Control plane (management): create/delete the storage account, change settings, manage keys, assign roles etc.
- Data plane: actually reading/writing blobs, This needs data roles like Storage Blob Data Reader, Contributor, or Owner.

### Example usecase
- Consider a user has "Owner" permissions to a storage account, this is a control plane role
- By default, this user wont have access to the data inside the storage account for editing/modifying (this is if access is going through entra, if access key is used he will be able to access the data)
- An access key based authentication to a storage account is an all-or-nothing kind of access which makes it hard to track who accessed what, so administrators might turn off "Allow storage account key access"
- In cases like these, the owner needs a data plane role like "Storge account data reader" for accessing the data inside the storage account, because by default control plane roles done have access to the data plane

## Setting up RBAC for Virtual Machines
- By default, we connect to virtual machines using the admin username and password
- If we enable "Login with microsoft Entra ID" when creating the VM, we can setup RBAC for logging in.
- This is essentially the control-plane/data-plane split up for virtual machines
- This allows us to assign Virtual Machine access roles to users instead of giving them the admin username and password
- Based on the role assigned to them, they can RDP/SSH into the machine using their Entra ID login credentials of their account 