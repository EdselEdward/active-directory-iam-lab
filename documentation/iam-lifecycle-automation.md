
# IAM Lifecycle Automation

## Project Overview

This project demonstrates Identity and Access Management (IAM) lifecycle automation using PowerShell and Active Directory in a Windows Server 2022 lab environment.

The automation covers the three main stages of the employee identity lifecycle:

- **Joiner:** Creating new employee accounts and assigning departmental security groups.
- **Mover:** Updating employee details, changing departmental group memberships, and moving accounts between Organizational Units (OUs).
- **Leaver:** Disabling employee accounts and removing departmental group memberships while retaining the accounts for administrative and audit purposes.

## Lab Environment

- Windows Server 2022
- Active Directory Domain Services
- PowerShell
- Domain: `edwardtech.local`
- VirtualBox isolated internal network

## Automation Scripts

| Script | Purpose |
|---|---|
| `New-Employee.ps1` | Creates employee accounts, assigns department details, and adds users to the appropriate global security group. |
| `Move-Employee.ps1` | Transfers employees between departments, updates job titles, changes group membership, and moves accounts to the appropriate OU. |
| `Disable-Employee.ps1` | Disables employee accounts and removes departmental security-group memberships after confirmation. |
| `Write-IAMLog.ps1` | Provides a reusable function for recording IAM actions, timestamps, usernames, statuses, and details. |

## Testing and Validation

The scripts were tested in the isolated Active Directory lab using fictional employee accounts.

### Joiner Testing

- Created a new employee account.
- Assigned the correct department and job title.
- Added the employee to the appropriate global security group.
- Enabled the account and required a password change at next logon.
- Tested duplicate username detection.

### Mover Testing

- Transferred an employee from IT to Finance.
- Updated the department and job title.
- Removed the previous departmental group membership.
- Added the new departmental group membership.
- Moved the account to the Finance Organizational Unit.

### Leaver Testing

- Required explicit confirmation before offboarding.
- Disabled the employee account.
- Removed departmental security-group membership.
- Retained the account instead of deleting it.

### Audit Logging

- Recorded successful Joiner, Mover, and Leaver operations.
- Recorded a failed Joiner attempt when a duplicate username was entered.
- Verified the audit log entries on the domain controller.

## IAM Concepts Demonstrated

- User provisioning and deprovisioning
- Joiner, Mover, and Leaver (JML) lifecycle management
- Role-based access through security-group membership
- Least-privilege access principles
- Organizational Unit management
- PowerShell automation
- Audit logging and accountability
- Account retention during offboarding

## Project Limitations

This is an educational lab demonstration, not a production-ready IAM solution.

The scripts do not currently implement transactional rollback if an operation fails partway through. Production implementations would require additional safeguards, validation, error recovery, privileged access controls, and centralized log protection.

## Conclusion

This project demonstrates practical IAM administration through Active Directory and PowerShell. It provides hands-on experience with employee identity provisioning, departmental transfers, offboarding, access management, and audit logging.
