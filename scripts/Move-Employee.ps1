
# ==========================================
# Edward Technologies - IAM Mover Automation
# ==========================================

Import-Module ActiveDirectory
. C:\IAM-Automation\Write-IAMLog.ps1

$ErrorActionPreference = "Stop"
$Username = ""

try {
    Write-Host "`n=== EMPLOYEE DEPARTMENT TRANSFER ===" -ForegroundColor Cyan

    $Username = (Read-Host "Enter employee username").Trim()
    $DepartmentInput = (Read-Host "Enter new department (IT, HR, Finance)").Trim()
    $Title = (Read-Host "Enter new job title").Trim()

    if ([string]::IsNullOrWhiteSpace($Username) -or
        [string]::IsNullOrWhiteSpace($Title)) {
        throw "Username and job title cannot be blank."
    }

    # Identify destination group and OU
    switch ($DepartmentInput.ToUpper()) {
        "IT" {
            $Department = "IT"
            $Group = "GG_IT_Staff"
            $TargetOU = "OU=IT,OU=Edward Technologies,DC=edwardtech,DC=local"
        }
        "HR" {
            $Department = "HR"
            $Group = "GG_HR_Staff"
            $TargetOU = "OU=Human Resources,OU=Edward Technologies,DC=edwardtech,DC=local"
        }
        "FINANCE" {
            $Department = "Finance"
            $Group = "GG_Finance_Staff"
            $TargetOU = "OU=Finance,OU=Edward Technologies,DC=edwardtech,DC=local"
        }
        default {
            throw "Invalid department entered."
        }
    }

    # Confirm employee exists and is enabled
    $Employee = Get-ADUser -Identity $Username `
        -Properties Enabled,Department,Title,DistinguishedName `
        -ErrorAction Stop

    if (-not $Employee.Enabled) {
        throw "Cannot transfer a disabled employee account."
    }

    # Confirm destination group and OU exist
    Get-ADGroup -Identity $Group -ErrorAction Stop | Out-Null
    Get-ADOrganizationalUnit -Identity $TargetOU -ErrorAction Stop | Out-Null

    # Remove existing departmental group memberships
    $DepartmentGroups = @(
        "GG_IT_Staff",
        "GG_HR_Staff",
        "GG_Finance_Staff"
    )

    foreach ($ExistingGroup in $DepartmentGroups) {
        $Membership = Get-ADGroupMember -Identity $ExistingGroup |
            Where-Object {
                $_.DistinguishedName -eq $Employee.DistinguishedName
            }

        if ($Membership) {
            Remove-ADGroupMember -Identity $ExistingGroup `
                -Members $Employee.DistinguishedName `
                -Confirm:$false
        }
    }

    # Assign new departmental security group
    Add-ADGroupMember -Identity $Group `
        -Members $Employee.DistinguishedName

    # Update employee details
    Set-ADUser -Identity $Username `
        -Department $Department `
        -Title $Title

    # Move account to destination OU
    Move-ADObject -Identity $Employee.DistinguishedName `
        -TargetPath $TargetOU

    # Record successful operation
    Write-IAMLog -Action "Mover" `
        -Username $Username `
        -Status "Success" `
        -Details "Transferred to $Department and assigned to $Group"

    Write-Host "`nEmployee successfully transferred!" -ForegroundColor Green
    Write-Host "Username: $Username"
    Write-Host "Department: $Department"
    Write-Host "Security Group: $Group"
    Write-Host "Job Title: $Title"
}
catch {
    Write-IAMLog -Action "Mover" `
        -Username $Username `
        -Status "Failed" `
        -Details $_.Exception.Message

    Write-Host "`nERROR: $($_.Exception.Message)" -ForegroundColor Red
}
