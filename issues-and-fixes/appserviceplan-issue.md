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

```text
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

- Register an MFA method at <https://aka.ms/mfasetup>
- Use `-UseDeviceAuthentication` on `Connect-AzAccount`
- `Update-AzConfig -EnableLoginByWam $false`

---

## Problem 2: Plain `Unauthorized` (the real cause: quota = 0)

**Error (even after MFA and a clean re-login):**

```text
New-AzAppServicePlan: Operation returned an invalid status code 'Unauthorized'
```

**What I wrongly suspected:** stale token, wrong tenant, missing role. None of these were the issue.

**How I found the real cause:** bypass the cmdlet and call the ARM API directly, which returns the full error body.

```powershell
$sub = (Get-AzContext).Subscription.Id
$body = '{"location":"centralus","kind":"linux
