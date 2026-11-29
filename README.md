# Active Directory & IAM Automation Lab

A hands-on Identity and Access Management (IAM) lab built using Windows Server 2022, Active Directory Domain Services, Windows 11 Pro, and PowerShell.

This project demonstrates how user identities, departmental access, and employee lifecycle processes can be managed and automated in an Active Directory environment.

## Project Objectives

- Build and configure an Active Directory domain.
- Organize users and resources using Organizational Units.
- Implement role-based access using security groups.
- Apply the AGDLP group nesting model.
- Configure departmental file access permissions.
- Automate Joiner, Mover, and Leaver (JML) processes using PowerShell.
- Implement basic IAM audit logging.

## Lab Environment

| Component | Configuration |
|---|---|
| Domain Controller | Windows Server 2022 |
| Client Machine | Windows 11 Pro |
| Domain | `edwardtech.local` |
| Virtualization | Oracle VirtualBox |
| Network | Isolated Internal Network |
| Automation | PowerShell |
| Directory Service | Active Directory Domain Services |

## Active Directory Configuration

The lab includes:

- IT, Human Resources, and Finance Organizational Units.
- Departmental Global Security Groups.
- Domain Local Security Groups.
- AGDLP group nesting.
- Departmental file shares and NTFS permissions.
- Domain-joined Windows 11 client.

## IAM Lifecycle Automation

PowerShell scripts automate the three main stages of the employee identity lifecycle.

| Lifecycle Stage | Script | Function |
|---|---|---|
| Joiner | `New-Employee.ps1` | Creates accounts and assigns departmental access. |
| Mover | `Move-Employee.ps1` | Updates employee details, group membership, and OU placement. |
| Leaver | `Disable-Employee.ps1` | Disables accounts and removes departmental access. |
| Audit Logging | `Write-IAMLog.ps1` | Records IAM actions and operation statuses. |

All three lifecycle processes were tested using fictional employee accounts in the isolated lab.

## Access Control Validation

Departmental access was tested using separate IT, HR, and Finance accounts.

The tests confirmed that:

- IT users could access IT resources but not HR or Finance resources.
- HR users could access HR resources but not IT or Finance resources.
- Finance users could access Finance resources but not IT or HR resources.

## Repository Structure

```text
active-directory-iam-lab/
├── documentation/
│   ├── baseline-configuration.md
│   └── iam-lifecycle-automation.md
├── screenshots/
├── scripts/
│   ├── New-Employee.ps1
│   ├── Move-Employee.ps1
│   ├── Disable-Employee.ps1
│   ├── Write-IAMLog.ps1
│   └── README.md
└── README.md
```

## Documentation

- [Baseline Configuration](documentation/baseline-configuration.md)
- [IAM Lifecycle Automation](documentation/iam-lifecycle-automation.md)
- [PowerShell Automation Scripts](scripts/README.md)

## Screenshots

Configuration and testing evidence is available in the [screenshots folder](screenshots/).

## Skills Demonstrated

- Active Directory administration
- Identity and Access Management
- User provisioning and deprovisioning
- Joiner, Mover, and Leaver lifecycle management
- Role-based access control concepts
- AGDLP group nesting
- Organizational Unit administration
- NTFS permissions
- PowerShell scripting and automation
- IAM audit logging
- Access control validation

## Project Scope

This is an educational hands-on lab, not a production IAM deployment. The scripts demonstrate core lifecycle operations but do not yet implement transactional rollback or enterprise-grade safeguards.

## Author
**Edsel Edward**

Computer Information Systems Student at Monroe University  
Focus: Identity and Access Management (IAM) and Cybersecurity
Computer Information Systems Student  
Focus: Identity and Access Management (IAM) and Cybersecurity
