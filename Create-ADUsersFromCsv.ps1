<#
.SYNOPSIS
    Bulk creates Active Directory users from a CSV file.
.DESCRIPTION
    Imports user data from a specified CSV file and creates enabled AD user accounts
    in their designated Organizational Units (OUs) with a mandatory password change at first logon.
#>

Import-Module ActiveDirectory -ErrorAction Stop

# Configuration
$csvPath = ".\new_users.csv"
$domainSuffix = "server.domain"

# Verify CSV file exists
if (-not (Test-Path -Path $csvPath)) {
    Write-Host "ERROR: CSV file not found at '$csvPath'." -ForegroundColor Red
    exit 1
}

# Prompt securely for the initial password instead of hardcoding it
$password = Read-Host "Enter temporary password for new users" -AsSecureString
$users = Import-Csv -Path$csvPath

foreach ($user in $users) {$fullName = "$($user.FirstName) $($user.LastName)"
    $upn = "$($user.SamAccountName)@$domainSuffix"

    try {
        New-ADUser `
            -Name $fullName `
            -GivenName $user.FirstName `
            -Surname $user.LastName `
            -SamAccountName $user.SamAccountName `
            -UserPrincipalName $upn `
            -Title $user.Title `
            -Department $user.Department `
            -Path $user.OU `
            -AccountPassword $password `
            -ChangePasswordAtLogon $true `
            -Enabled $true `
            -ErrorAction Stop

        Write-Host "SUCCESS: Created user '$fullName' ($($user.SamAccountName))" -ForegroundColor Green
    }
    catch {
        Write-Host "FAILED: Could not create '$fullName' ($($user.SamAccountName)). Reason: $($_.Exception.Message)" -ForegroundColor Red
    }
}