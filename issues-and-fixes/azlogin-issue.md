# Azure CLI: `az login` popup only shows my personal Microsoft account

**Context:** AZ-104 lab on Windows. PowerShell `Connect-AzAccount` worked with the lab user, but `az login` would not let me sign in with the same account.
**Date:** December 2026

---

## TL;DR

`az login` opened a **Windows account broker (WAM) popup** that only knows personal Microsoft accounts. My lab user is an **Entra ID** account (`<user>@<tenant>.onmicrosoft.com`), so the popup rejected it. Fix: use **device code login** or **turn off the broker**.

---

## Symptom

- Ran `az login --tenant <tenant-id>`.
- A Windows sign-in popup appeared and listed only my personal Gmail-based Microsoft account.
- Clicking **Add account** and entering `labadmin@<tenant>.onmicrosoft.com` gave:

```text
That Microsoft account doesn't exist. Enter a different account or get a new one.
```

## Cause

- Newer Azure CLI versions on Windows use **WAM (Web Account Manager)** for login by default.
- The WAM popup treats the typed address as a **personal Microsoft account** (live.com / Gmail-linked) lookup.
- `<user>@<tenant>.onmicrosoft.com` is a **work/school-style Entra ID account**, so the personal-account lookup says it doesn't exist.
- The account itself was fine. PowerShell's `Connect-AzAccount` had already signed in with it.

## Fix

### Option A: device code login (fastest, no config change)

```powershell
az login --tenant <tenant-id> --use-device-code
```

1. It prints a code and the URL `https://microsoft.com/devicelogin`.
2. Open the URL in an **InPrivate / incognito** window, so it doesn't auto-pick the personal Gmail session.
3. Enter the code, choose **Use another account**, and type `<user>@<tenant>.onmicrosoft.com`.
4. Complete the MFA prompt.

### Option B: turn off the broker so `az login` uses the normal browser sign-in page

```powershell
az config set core.enable_broker_on_windows=false
az login --tenant <tenant-id>
```

The regular browser page lets you type the Entra ID account directly.

## Verify

```powershell
az account show --query "{user:user.name, subscription:name}" -o table
```

The `user` column should show the lab account. If the wrong subscription is active:

```powershell
az account set --subscription <subscription-id>
```

---

## Things to remember

- **PowerShell and Azure CLI keep separate logins.** Being signed in with `Connect-AzAccount` does not sign in `az`, and the reverse is also true. Both can be signed in at once.
- **Check who you are in each tool:**
  - PowerShell: `Get-AzContext | Format-List Account, Subscription, Tenant`
  - CLI: `az account show`
- **Pass `--tenant`** on `az login` if the account is in a specific tenant or you have several.
- **If MFA is required** for create/update/delete in the tenant, the CLI login needs the MFA step too.
- **To re-enable the broker later:** `az config set core.enable_broker_on_windows=true`
