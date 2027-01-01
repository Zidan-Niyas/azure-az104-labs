# Day 2: Storage

**Problem.** A media team stores uploads that are busy for a month and rarely touched afterwards. A partner needs temporary upload access that you can cancel at any moment. Deleted files must be recoverable for two weeks. A second account must receive a copy of new uploads automatically. Staff also need a shared drive mounted on a Linux VM. An internal app must read the files with no stored secrets.

**Constraints**

- No account keys in any script, except where the file share mount truly needs one.
- Copy a folder of test files using AzCopy.
- Practise immutability on a throwaway container and leave the policy **unlocked**. A locked policy cannot be removed.+

**Verification**

- [ ] The partner SAS uploads a file, then fails after you revoke it without rotating keys.
- [ ] A deleted blob can be restored.
- [ ] A new blob appears in the second account after a short delay.
- [ ] The lifecycle rule shows the right tiers and day counts.
- [ ] The VM reads and writes to the share, including after a reboot.
- [ ] The app’s identity can read blobs but cannot upload.

**Explain back:** Which redundancy did you pick and why? What did object replication require? Why is Contributor not enough to read blob data with Entra ID?
