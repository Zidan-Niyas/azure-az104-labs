# Day 1: Identity and governance

**Problem.** A company is onboarding a small team. Developers need to manage resources in the dev environment only. An operator must be able to start, restart and deallocate VMs but never create or delete them. An external auditor needs read access using their own account. Finance wants every resource tagged with a cost centre, including ones that already exist. Nothing may be deployed outside Indian regions, and the shared resource group must survive an accidental delete.

**Constraints**

- Create at least five users in one bulk operation.
- Use groups for access, never direct user assignments.
- Dynamic groups and self-service password reset may need Entra ID P1. Use a trial if your tenant allows it, otherwise read up on them.

**Verification**

- [X] Signed in as the operator, you can deallocate a VM, and creating or deleting one is refused.
- [X] A developer sees nothing they can change outside the dev group.
- [X] The auditor can view but not edit.
- [X] Deploying to East US fails with a policy error.
- [X] A resource that existed before your tag policy now has the tag.
- [X] Deleting the shared resource group fails, but editing a resource in it works.

**Explain back:** How do Azure RBAC roles differ from Entra ID roles? Why did existing resources need an extra step? What would a ReadOnly lock have broken?