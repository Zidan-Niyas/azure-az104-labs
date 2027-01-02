# Explain Back Questions

## How do Azure RBAC roles differ from Entra ID roles? 
- Azure RBAC roles lets us assign Role Based access (Job Function roles, Custom roles and Priviliged Admin roles) to users and groups for Azure resources, resource groups and subscriptions
- Entra ID roles let us assign Admin roles to users for granting access to perform priviliged actions in Microsoft Entra ID. Basically for delegating Entra ID actions to users.

## Why did existing resources need an extra step? 
- Existing resources needed to be remediated based on the modify policy that has been setup. 
- Remediation tasks modify the existing resources to be compliant with the policy

## What would a ReadOnly lock have broken?
- ReadOnly block would not allow editing anything in the resource group, that would be be against the requirement, so we need to use a CanNotDelete lock

