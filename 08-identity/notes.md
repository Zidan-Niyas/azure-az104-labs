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