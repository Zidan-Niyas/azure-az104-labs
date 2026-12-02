# Troubleshooting: `New-AzAppServicePlan` returns "Unauthorized"

**Context:** AZ-104 lab, creating an App Service plan and web app with PowerShell (`10-webapp.ps1`).
**Date:** December 2026

---

## TL;DR

The `Unauthorized` error was **not** a permissions or token problem. It was a **quota problem**: the subscription had an **F1 (Free) App Service quota of 0**. Azure reports quota failures as `Unauthorized`, which makes them look like auth errors.

There was also a separate MFA requirement and a separate `az login` popup issue. All three are documented below.

---

## Environment

- Windows, PowerShell 7 (`pwsh`), Az module
- Account: `labadmin@<tenant>.onmicrosoft.com` (Owner role on the subscription)
- Personal lab subscription (new/trial-type subscription)
- Resource group `rg-dev-eus`, location `centralus`

## The script

```powershell
$AppServicePlan    = "asp-web-dev-plan-01"
$ResourceGroupName = "rg-dev-eus"
$Location          = "centralus"
$WebAppName        = "app-web-dev-012026"

New-AzAppServicePlan -ResourceGroupName $ResourceGroupName `
  -Location $Location -Name $AppServicePlan -Tier "Free" -Linux

New-AzWebApp -ResourceGroupName $ResourceGroupName `
  -Name $WebAppName -Location $Location -AppServicePlan $AppServicePlan
```

---

## Problem 1: MFA required (real, but not the main cause)

**Error:**

```
Resource 'asp-web-dev-plan-01' was disallowed by Azure: You are receiving this error because you
tried to create, update or delete Azure resources without authenticating through MFA...
Connect-AzAccount -Tenant (Get-AzContext).Tenant.Id -ClaimsChallenge "<long string>"
```

**Cause:** the tenant requires MFA for create/update/delete operations, and the session token had no MFA claim.

**Fix:** re-authenticate using the claims challenge shown in the error, and complete MFA in the browser.

```powershell
Connect-AzAccount -Tenant (Get-AzContext).Tenant.Id -ClaimsChallenge "<string from the error>"
```

Other MFA fixes if the prompt doesn't appear:
- Register an MFA method at https://aka.ms/mfasetup
- Use `-UseDeviceAuthentication` on `Connect-AzAccount`
- `Update-AzConfig -EnableLoginByWam $false`

---

## Problem 2: Plain `Unauthorized` (the real cause: quota = 0)

**Error (even after MFA and a clean re-login):**

```
New-AzAppServicePlan: Operation returned an invalid status code 'Unauthorized'
```

**What I wrongly suspected:** stale token, wrong tenant, missing role. None of these were the issue.

**How I found the real cause:** bypass the cmdlet and call the ARM API directly, which returns the full error body.

```powershell
$sub = (Get-AzContext).Subscription.Id
$body = '{"location":"centralus","kind":"linux","sku":{"name":"F1","tier":"Free"},"properties":{"reserved":true}}'
Invoke-AzRestMethod -Method PUT -Path "/subscriptions/$sub/resourceGroups/rg-dev-eus/providers/Microsoft.Web/serverfarms/asp-web-dev-plan-01?api-version=2022-03-01" -Payload $body
```

**Response (key part):**

```
StatusCode : 401
"Code": "Unauthorized",
"Message": "Operation cannot be completed without additional quota.
  Current Limit (F1 App Service instances): 0
  Current Usage: 0
  Amount required for this deployment (F1 App Service instances): 1"
```

**Cause:** the subscription's Free-tier App Service quota is 0, so no F1 plan can be created. This is common on new, trial, or restricted subscriptions.

### Ways to fix it

1. **Try other regions** (quota is per region):

   ```powershell
   foreach ($loc in "eastus","eastus2","westus2","westeurope","southeastasia","centralindia") {
       try {
           New-AzAppServicePlan -ResourceGroupName "rg-dev-eus" -Name "asp-web-dev-plan-01" -Location $loc -Tier "Free" -Linux | Out-Null
           Write-Host "Created in $loc"; break
       } catch { Write-Host "$loc failed" }
   }
   ```

   The web app must use the same region as the plan.

2. **Use a paid tier** (Basic B1, a few dollars a month; delete the plan after the lab):

   ```powershell
   New-AzAppServicePlan -ResourceGroupName $ResourceGroupName -Location $Location `
     -Name $AppServicePlan -Tier "Basic" -WorkerSize "Small" -Linux
   ```

3. **Request a quota increase:** Azure portal → **Quotas** → provider **App Service** → New Quota Request.

Result: _(fill in which option worked, e.g. region/SKU used)_

---

## Problem 3: `az login` popup only offers my personal Gmail

**Symptom:** `az login` opened a Windows sign-in popup showing only my personal Microsoft account. Adding `labadmin@<tenant>.onmicrosoft.com` there gave:

```
That Microsoft account doesn't exist.
```

**Cause:** the popup is the **Windows account broker (WAM)**, which treats the address as a personal Microsoft account. The lab user is an Entra ID (work/school-style) account, so it fails there.

**Fix (either one):**

```powershell
# Option A: device code login (open the URL in an InPrivate window, choose "Use another account")
az login --tenant <tenant-id> --use-device-code

# Option B: disable the broker so az uses the normal browser flow
az config set core.enable_broker_on_windows=false
az login --tenant <tenant-id>
```

---

## Error cheat sheet

| Message | Real meaning | Check |
|---|---|---|
| `Unauthorized` from App Service cmdlets | Often a **quota** error in disguise | Re-run via `Invoke-AzRestMethod` and read the body |
| `disallowed by Azure ... without authenticating through MFA` | Token has no MFA claim | Re-login with `-ClaimsChallenge` |
| `AuthorizationFailed` (403) | Real RBAC problem | `Get-AzRoleAssignment` |
| `RequestDisallowedByPolicy` | Azure Policy is blocking it | Check the policy named in the error |

---

## Lessons learned

- **Azure's `Unauthorized` doesn't always mean auth.** Read the full response body before changing logins or roles.
- **Older cmdlets hide detail.** `Invoke-AzRestMethod` (or `-Debug`) shows the real error message.
- **Check quotas on new subscriptions** before assuming a permissions problem: portal → Quotas, or just try another region/SKU.
- **Owner role ≠ quota.** Roles control what you can do; quotas control how much.
- **PowerShell and Azure CLI keep separate logins.** Verify each one:
  - `Get-AzContext | Format-List Account, Subscription, Tenant`
  - `az account show`
- **Add `$ErrorActionPreference = "Stop"`** at the top of scripts so later commands don't run against a resource that was never created.
- **Name resource groups honestly.** `rg-dev-eus` in `centralus` is allowed but confusing.
- **Free/Shared tiers don't support some App Service features** (for example the built-in MCP preview needs Basic or higher).

## Handy commands

```powershell
Get-AzContext | Format-List Name, Account, Subscription, Tenant   # who am I in PowerShell
Get-AzRoleAssignment -SignInName "<user>" | Select RoleDefinitionName, Scope
az account show --query "{user:user.name, subscription:name}" -o table   # who am I in the CLI
az webapp list-runtimes --os-type linux                            # valid runtime strings
```