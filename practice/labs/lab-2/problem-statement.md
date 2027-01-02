# Day 2: Storage

**Problem.** A media team stores uploads that are busy for a month and rarely touched afterwards. A partner needs temporary upload access that you can cancel at any moment. Deleted files must be recoverable for two weeks. A second account must receive a copy of new uploads automatically. Staff also need a shared drive mounted on a Linux VM. An internal app must read the files with no stored secrets.

**Constraints**

- No account keys in any script, except where the file share mount truly needs one.
- Copy a folder of test files using AzCopy.
- Practise immutability on a throwaway container and leave the policy **unlocked**. A locked policy cannot be removed.+

**Verification**

- [X] A deleted blob can be restored.
- [X] A new blob appears in the second account after a short delay.
- [X] The lifecycle rule shows the right tiers and day counts.
- [X] The VM reads and writes to the share, including after a reboot.
- [X] The app’s identity can read blobs but cannot upload.

**Explain back:** Which redundancy did you pick and why? What did object replication require? Why is Contributor not enough to read blob data with Entra ID?
- I used object replication onto another account so that every blob gets a copy in another storage account
- Object replication requires versioning on both storage accounts and change feed enabled on the source
- Also, object replication works between containers inside a storage account based on object replication rules
- Dedicated storage account reader role is needed for reading storage blobs, normal Reader role doesnt have the persmission for this
