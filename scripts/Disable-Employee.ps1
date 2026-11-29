
# ==========================================
# Edward Technologies - IAM Leaver Automation
# ==========================================

Import-Module ActiveDirectory
. C:\IAM-Automation\Write-IAMLog.ps1

$ErrorActionPreference = "Stop"
$Username = ""

try {
    Write-Host "`n=== EMPLOYEE OFFBOARDING ===" -ForegroundColor Cyan

    $Username = (Read-Host "Enter employee username").Trim()

    if ([string]::IsNullOrWhiteSpace($Username)) {
        throw "Username cannot be blank."
    }

    # Retrieve employee account
    $Employee = Get-ADUser -Identity $Username `
        -Properties Enabled,Department,Title `
        -ErrorAction Stop

    # Display employee details
    Write-Host "`nEmployee Details:" -ForegroundColor Yellow
    Write-Host "Name: $($Employee.Name)"
    Write-Host "Username: $($Employee.SamAccountName)"
    Write-Host "Department: $($Employee.Department)"
    Write-Host "Job Title: $($Employee.Title)"
    Write-Host "Account Enabled: $($Employee.Enabled)"

    # Check whether account is already disabled
    if (-not $Employee.Enabled) {
        throw "This employee account is already disabled."
    }

    # Require confirmation
    $Confirmation = Read-Host "`nType YES to confirm employee offboarding"

    if ($Confirmation -cne "YES") {
        throw "Offboarding cancelled. No account changes were made."
    }

    # Disable employee account
    Disable-ADAccount -Identity $Username -ErrorAction Stop

    # Remove departmental security-group memberships
    $DepartmentGroups = @(
        "GG_IT_Staff",
        "GG_HR_Staff",
        "GG_Finance_Staff"
    )

    foreach ($Group in $DepartmentGroups) {
        $Membership = Get-ADGroupMember -Identity $Group |
            Where-Object { $_.SamAccountName -eq $Username }

        if ($Membership) {
            Remove-ADGroupMember -Identity $Group `
                -Members $Username `
                -Confirm:$false `
                -ErrorAction Stop
        }
    }

    # Record successful operation
    Write-IAMLog -Action "Leaver" `
        -Username $Username `
        -Status "Success" `
        -Details "Account disabled and departmental group memberships removed"

    Write-Host "`nEmployee successfully offboarded!" -ForegroundColor Green
    Write-Host "Account disabled: Yes"
    Write-Host "Departmental access removed: Yes"
    Write-Host "Account deleted: No"
}
catch {
    Write-IAMLog -Action "Leaver" `
        -Username $Username `
        -Status "Failed" `
        -Details $_.Exception.Message

    Write-Host "`nERROR: $($_.Exception.Message)" -ForegroundColor Red
}
