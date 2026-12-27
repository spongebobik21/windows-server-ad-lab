# Active Directory Bulk User Creation (PowerShell)

A PowerShell script to automate onboarding by creating multiple Active Directory user accounts from a CSV file.

## Features
- Imports user attributes (`FirstName`, `LastName`, `SamAccountName`, `Title`, `Department`, `OU`) from a CSV file.
- Prompts securely for a temporary password using `Read-Host -AsSecureString` (no hardcoded credentials).
- Places each user into the specified Organizational Unit (OU).
- Enforces password change at first logon (`-ChangePasswordAtLogon $true`).
- Includes basic error handling with `try/catch` and `-ErrorAction Stop`.

## Prerequisites
- Windows Server with Active Directory Domain Services (AD DS) or RSAT installed.
- PowerShell `ActiveDirectory` module.
- Administrative privileges (e.g., Domain Admins or delegated OU permissions).

## Usage
1. Update `new_users.csv` with your user data and target OU Distinguished Names (DN).
2. Adjust `$domainSuffix` inside `Create-ADUsersFromCsv.ps1` to match your domain.
3. Open **PowerShell as Administrator** and run:
   ```powershell
   .\Create-ADUsersFromCsv.ps1
