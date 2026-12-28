# AZ-104: 7-Day Hands-On Lab Plan

Prepared for Zidan, 28 December 2026

## How to run this

Budget 2 to 3 hours a day. Each day gives you requirements, not steps.

- **Before Day 1:** take Microsoft’s free AZ-104 practice assessment and note your score by section. Retake it after Day 7.
- **Set a budget alert** on the subscription before creating anything.
- **One resource group per day** (`rg-day1`, `rg-day2` and so on). Delete it when you finish, unless a later task says to keep it.
- **Try first, then look up.** Give each problem 20 minutes before opening Microsoft Learn.
- **Vary the tool.** Do each new task in the portal or CLI, then redo at least one part with the other. From Day 5, use Bicep.
- **Keep a log:** what broke, the error message and the fix. This is your revision sheet.
- **A day is done** only when every check passes and you can answer the explain-back questions without notes.

## Day 1: Identity and governance

**Problem.** A company is onboarding a small team. Developers need to manage resources in the dev environment only. An operator must be able to start, restart and deallocate VMs but never create or delete them. An external auditor needs read access using their own account. Finance wants every resource tagged with a cost centre, including ones that already exist. Nothing may be deployed outside Indian regions, and the shared resource group must survive an accidental delete.

**Constraints**

- Create at least five users in one bulk operation.
- Use groups for access, never direct user assignments.
- Dynamic groups and self-service password reset may need Entra ID P1. Use a trial if your tenant allows it, otherwise read up on them.

**Verification**

- [ ] Signed in as the operator, you can deallocate a VM, and creating or deleting one is refused.
- [ ] A developer sees nothing they can change outside the dev group.
- [ ] The auditor can view but not edit.
- [ ] Deploying to East US fails with a policy error.
- [ ] A resource that existed before your tag policy now has the tag.
- [ ] Deleting the shared resource group fails, but editing a resource in it works.

**Explain back:** How do Azure RBAC roles differ from Entra ID roles? Why did existing resources need an extra step? What would a ReadOnly lock have broken?

## Day 2: Storage

**Problem.** A media team stores uploads that are busy for a month and rarely touched afterwards. A partner needs temporary upload access that you can cancel at any moment. Deleted files must be recoverable for two weeks. A second account must receive a copy of new uploads automatically. Staff also need a shared drive mounted on a Linux VM. An internal app must read the files with no stored secrets.

**Constraints**

- No account keys in any script, except where the file share mount truly needs one.
- Copy a folder of test files using AzCopy.
- Practise immutability on a throwaway container and leave the policy **unlocked**. A locked policy cannot be removed.

**Verification**

- [ ] The partner SAS uploads a file, then fails after you revoke it without rotating keys.
- [ ] A deleted blob can be restored.
- [ ] A new blob appears in the second account after a short delay.
- [ ] The lifecycle rule shows the right tiers and day counts.
- [ ] The VM reads and writes to the share, including after a reboot.
- [ ] The app’s identity can read blobs but cannot upload.

**Explain back:** Which redundancy did you pick and why? What did object replication require? Why is Contributor not enough to read blob data with Entra ID?

## Day 3: Networking

**Problem.** Build a hub and two spokes. A web VM lives in one spoke and a database VM in the other. Traffic between them must pass through a Linux VM in the hub acting as a router. Only the web tier may reach the database port, and rules must not mention IP addresses for the web servers. A storage account must be reachable only by a private address, using its normal hostname.

**Constraints**

- No public IPs on the database or router VMs.
- Do not deploy Azure Firewall, a VPN gateway or Bastion, to keep costs down. Read about them instead.
- New virtual networks may have no default outbound internet access. Work out how your VMs will install packages.

**Verification**

- [ ] Web reaches the database port. A third VM or another port is refused.
- [ ] Next hop from the web VM to the database shows your router’s IP.
- [ ] Stopping the router VM breaks spoke-to-spoke traffic.
- [ ] IP flow verify names the NSG rule that blocks a denied connection.
- [ ] From a VM, `nslookup` of the storage hostname returns a private IP.
- [ ] Public access to the storage account is refused.

**Explain back:** Why is peering not enough between spokes? What did IP forwarding do, and where did you set it? How would a service endpoint have differed?

## Day 4: VMs, scaling and load balancing

**Problem.** A web tier must survive a datacenter failure, grow under load and shrink when idle. Each new server must set itself up and show its own name on the home page. Users reach one address. A separate single VM needs more disk space and a larger size without being rebuilt.

**Constraints**

- Nobody signs in to a server to configure it.
- No public IPs on the instances.
- Keep the instance maximum small (3) and use the cheapest sizes that work.

**Verification**

- [ ] Refreshing the public address shows different server names.
- [ ] Instances are spread across zones.
- [ ] A CPU stress test adds an instance, and it is removed after the load stops.
- [ ] You change the home page script and existing instances show the new version.
- [ ] The single VM’s filesystem, not just its disk, shows the extra space.

**Explain back:** Why were inbound connections blocked until you allowed them? When would you use an availability set instead? What does the health probe decide?

## Day 5: App Service, containers and Bicep

**Problem.** Release a web app with a safe way to test and roll back. Its test database setting must never reach production. It must call a private VM. Separately, a small API must run as a container that costs nothing for compute when idle. Then make the environment repeatable: dev and prod from the same code.

**Constraints**

- Build the image in Azure Container Registry. If your subscription blocks ACR Tasks, build locally and push.
- No registry passwords.
- Write the Bicep for the App Service part yourself, with parameter files.

**Verification**

- [ ] A swap changes production, and a second swap restores it.
- [ ] The staging-only setting stays in staging.
- [ ] The app gets a response from the VM’s private IP.
- [ ] The container app drops to zero replicas, then answers a new request.
- [ ] `what-if` on an unchanged deployment shows no meaningful changes.
- [ ] Deleting the resource group and redeploying gives you the same setup.

**Explain back:** Which plan tier did you need and why? How is VNet integration different from a private endpoint? What would Complete mode do to a resource you added by hand?

## Day 6: Monitoring and backup

**Problem.** Operations want to know when a VM is busy, silent or deleted, and not be disturbed during a maintenance window. They need to query logs across machines. A VM’s data must be backed up, a single lost file must be recoverable, and you need a plan for losing the region.

**Constraints**

- Create two small Linux VMs for this day.
- Write your own KQL.
- Try Site Recovery for one VM if your budget allows, using a **test** failover only.

**Verification**

- [ ] A stress test sends you an email.
- [ ] Deleting a test VM sends another.
- [ ] During the suppression window, the alert fires in the portal but no email arrives.
- [ ] One query lists machines silent for 5 minutes, and another charts average CPU per machine.
- [ ] You recover a deleted file without restoring the whole VM.

**Explain back:** What does each of the alert rule, action group, alert processing rule and data collection rule do? What is the difference between Azure Backup and Site Recovery?

**Cleanup note:** stop protection and delete backup data first. Soft delete may keep the vault from being removed for some days, so check for charges afterwards.

## Day 7: Capstone and break-fix

**Problem.** In 2 hours, without your earlier notes, deploy a two-tier application: a load-balanced web tier across zones, a private database VM, a storage account reachable privately, least-privilege access for a support group, one alert and daily backup.

**Then break it.** Introduce each fault, wait a while, and diagnose it from the symptoms:

1. An NSG rule with a higher priority that blocks the web port.
2. A health probe pointing at the wrong port.
3. A route sending traffic to an address where nothing is listening.
4. A missing private DNS link.
5. A ReadOnly lock, then try to restart a VM.

**Verification**

- [ ] Stopping one web VM does not take the site down.
- [ ] The database has no public access.
- [ ] The support group can do its job and nothing more.
- [ ] For each fault you named the tool that found it and fixed it.

Finish by retaking the practice assessment. Compare section scores with your first attempt, and spend the next week on the lowest two.
