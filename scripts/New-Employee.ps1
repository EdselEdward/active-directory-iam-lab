
# ==========================================
# Edward Technologies - IAM Joiner Automation
# ==========================================

Import-Module ActiveDirectory
. C:\IAM-Automation\Write-IAMLog.ps1

$ErrorActionPreference = "Stop"
$Username = ""

try {
    Write-Host "`n=== NEW EMPLOYEE ACCOUNT ===" -ForegroundColor Cyan

    $FirstName = (Read-Host "Enter first name").Trim()
    $LastName = (Read-Host "Enter last name").Trim()
    $Username = (Read-Host "Enter username").Trim()
    $DepartmentInput = (Read-Host "Enter department (IT, HR, Finance)").Trim()
    $Title = (Read-Host "Enter job title").Trim()

    if ([string]::IsNullOrWhiteSpace($FirstName) -or
        [string]::IsNullOrWhiteSpace($LastName) -or
        [string]::IsNullOrWhiteSpace($Username) -or
        [string]::IsNullOrWhiteSpace($Title)) {
        throw "Required employee information cannot be blank."
    }

    switch ($DepartmentInput.ToUpper()) {
        "IT" {
            $Department = "IT"
            $Group = "GG_IT_Staff"
        }
        "HR" {
            $Department = "HR"
            $Group = "GG_HR_Staff"
        }
        "FINANCE" {
            $Department = "Finance"
            $Group = "GG_Finance_Staff"
        }
        default {
            throw "Invalid department entered."
        }
    }

    # Check whether the username already exists
    $ExistingUser = Get-ADUser -Filter "SamAccountName -eq '$Username'"

    if ($ExistingUser) {
        throw "This username already exists."
    }

    # Confirm the destination group exists
    Get-ADGroup -Identity $Group -ErrorAction Stop | Out-Null

    # Request temporary password securely
    $Password = Read-Host "Enter temporary password" -AsSecureString

    # Create employee account
    New-ADUser `
        -Name "$FirstName $LastName" `
        -GivenName $FirstName `
        -Surname $LastName `
        -SamAccountName $Username `
        -UserPrincipalName "$Username@edwardtech.local" `
        -Department $Department `
        -Title $Title `
        -Path "OU=IAM-Lifecycle-Testing,OU=Edward Technologies,DC=edwardtech,DC=local" `
        -AccountPassword $Password `
        -Enabled $true `
        -ChangePasswordAtLogon $true `
        -ErrorAction Stop

    # Retrieve the newly created account by username
    $NewUser = Get-ADUser -Filter "SamAccountName -eq '$Username'" -ErrorAction Stop

    if (-not $NewUser) {
        throw "Account creation was attempted, but the account could not be retrieved."
    }

    # Add the account using its Distinguished Name
    Add-ADGroupMember `
        -Identity $Group `
        -Members $NewUser.DistinguishedName `
        -ErrorAction Stop

    # Record successful operation
    Write-IAMLog -Action "Joiner" `
        -Username $Username `
        -Status "Success" `
        -Details "$Department account created and assigned to $Group"

    Write-Host "`nEmployee account created successfully!" -ForegroundColor Green
    Write-Host "Username: $Username"
    Write-Host "Department: $Department"
    Write-Host "Security Group: $Group"
}
catch {
    Write-IAMLog -Action "Joiner" `
        -Username $Username `
        -Status "Failed" `
        -Details $_.Exception.Message

    Write-Host "`nERROR: $($_.Exception.Message)" -ForegroundColor Red
}
