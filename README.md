# Active Directory & IAM Lab

A hands-on Identity and Access Management (IAM) portfolio project built using Windows Server 2022, Windows 11 Pro, and Oracle VirtualBox.

## Project Overview

This project demonstrates the implementation of a small enterprise-style Active Directory environment, focusing on centralized identity management, role-based access control, and departmental resource security.

The lab provides a foundation for exploring practical IAM administration and security automation.

## Technologies Used

- Windows Server 2022
- Windows 11 Pro
- Active Directory Domain Services (AD DS)
- DNS
- Group Policy
- PowerShell (planned automation)
- Oracle VirtualBox 7.2.16
- SMB File Sharing
- NTFS Permissions

## Implemented Features

- Deployed a Windows Server 2022 domain controller.
- Created the `edwardtech.local` Active Directory domain.
- Configured Organizational Units for departmental separation.
- Created and managed domain user accounts.
- Implemented Global and Domain Local Security Groups.
- Applied the AGDLP access control model.
- Configured SMB file sharing and NTFS permissions.
- Tested authorized and unauthorized departmental access.
- Joined a Windows 11 Pro client to the domain.
- Created VirtualBox snapshots to preserve the working environment.

## Access Control Testing

The following access restrictions were successfully tested:

| User | IT | HR | Finance |
|---|---|---|---|
| John Smith | Allowed | Denied | Denied |
| Sarah James | Denied | Allowed | Denied |
| Michael Brown | Denied | Denied | Allowed |

## Repository Structure

```text
active-directory-iam-lab/
│
├── documentation/
│   └── baseline-configuration.md
│
└── README.md
```

## Planned Enhancements

- PowerShell Joiner-Mover-Leaver (JML) identity lifecycle automation.
- Least-privilege administration and delegated access.
- Group Policy security configurations.
- Advanced Active Directory auditing and event monitoring.
- Future Microsoft Entra ID hybrid identity exploration.

## Project Objective

The objective is to develop practical experience in Identity and Access Management, Active Directory administration, access control, and security operations through hands-on implementation and documentation.

**Project Status:** Baseline implementation completed. IAM enhancements in progress.
