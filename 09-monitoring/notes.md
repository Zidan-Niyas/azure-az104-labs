# Monitoring Notes

## Log Analytics Workspace
- A centralized location to view logs from your VMs
- You need a "Data Collection Rule" setup with the required VMs added with the type of logs needed
- Remember to log onto your machine once so that the logs can start coming in and we can view it from the log analytics workspace
- There is a specific query language used here called KQL
- You can create an alert rule using a custom log search command in the KQL window of the log analytics workspace logs

## VM Insights
- You can setup vm insights from Monitor -> Virtual insights -> Configure Insights -> Enable insights for the required VM
- Then we can view OS level insights (CPU, memory, disk, iops etc) from monitoring section of a VM

## Backup
- We can take backups of a VM by taking a snapshot and saving it in the Recovery Service Vault
- How to setup backup for a VM:
    - Create a Recovery Service Vault (Backup and Site Recovery service)
    - From the VM -> Backup -> Choose the created vault -> Create backup setup (with required configurations like time period etc.)
- Soft delete enabled in recovery service vault makes the backup data present even if we delete the backup data from the vault (this is necessary security feature for production systems)

## MARS Agent (Microsoft Azure Recovery Services Agent)
- Used to take backup of individual files/folders/volumes
- How to set it up:
    - Install the agent on the VM
    - Register the agent with the Recovery Service Vault
    - Take backup
- We can backup the files/folders on one vm and then restore these files/folders on another VM
- You need a recovery service vault "backup credential" to be passed onto the VM where the MARS agent needs to be setup (this is used for registering the agent with the vault from the VM)
- A passphrase is used when setting up the agent, this is needed when doing a restoration using the recovery service agent and needs to be safely stored (once lost, can't recover it through azure)
- Restoration on another agent:
    - Pass the vault credential and mars agent installer on to the new machine
    - Install the agent and register with the vault
    - Restore the data from the other server 

## Backup Reports
- In the "Recovery Services Vault" -> Diagnostic Settings -> Add
- Choose the logs you want to send
- Choose the "Log Analytics Workspace" you want to stream the logs to
- Save (initial push can take upto ~24 hours)
