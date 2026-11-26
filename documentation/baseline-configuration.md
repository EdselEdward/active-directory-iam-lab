# Active Directory & Identity Management Lab
## Baseline Technical Documentation

**Project:** Edward Technologies — Active Directory & IAM Lab  
**Environment:** Oracle VirtualBox 7.2.16  
**Domain:** `edwardtech.local`  
**Documentation Version:** 1.0  
**Status:** Baseline implementation completed and tested

---

## 1. Project Overview

This project involves building an isolated Windows Active Directory environment to demonstrate foundational Identity and Access Management (IAM) concepts.

The lab was designed to practise:

- Active Directory Domain Services (AD DS) deployment.
- Centralized user and group management.
- Organizational Unit (OU) administration.
- Group-based access control.
- AGDLP group nesting.
- SMB file sharing and NTFS permissions.
- Domain authentication and authorization testing.

The environment uses Windows Server 2022 as the domain controller and Windows 11 Pro as the domain client.

## 2. Virtual Infrastructure

The lab was developed using Oracle VirtualBox 7.2.16.

| Virtual Machine | Operating System | RAM | vCPUs | Disk |
|---|---|---:|---:|---:|
| ET-DC01 | Windows Server 2022 Desktop Experience | 2 GB | 2 | 45 GB |
| ET-CLIENT01 | Windows 11 Pro | 3 GB | 2 | 50 GB |

Both virtual machines use dynamically allocated virtual disks.

### Network Configuration

The virtual machines communicate through an isolated VirtualBox Internal Network named `ET-LAB`.

| Configuration | ET-DC01 | ET-CLIENT01 |
|---|---|---|
| IPv4 Address | 192.168.10.10 | 192.168.10.20 |
| Subnet Mask | 255.255.255.0 | 255.255.255.0 |
| Default Gateway | Not configured | Not configured |
| Preferred DNS | 192.168.10.10 | 192.168.10.10 |

The domain controller also serves as the DNS server.

## 3. Active Directory Configuration

The Windows Server 2022 machine was renamed to `ET-DC01`.

The Active Directory Domain Services role was installed, and the server was promoted to create a new forest.

**Domain configuration:**

- Domain Name: `edwardtech.local`
- NetBIOS Name: `EDWARDTECH`
- Domain Controller: `ET-DC01`
- DNS Server: `192.168.10.10`

## 4. Organizational Unit Structure

The following Organizational Unit structure was created to separate departmental accounts and resources.

```text
edwardtech.local
└── Edward Technologies
    ├── IT
    ├── Human Resources
    ├── Finance
    ├── Workstations
    └── Groups
```

The Organizational Units were configured with protection against accidental deletion.

## 5. User and Group Management

Three fictional departmental user accounts were created.

| Employee | Username | Department |
|---|---|---|
| John Smith | jsmith | IT |
| Sarah James | sjames | Human Resources |
| Michael Brown | mbrown | Finance |

### Security Groups

Global Security Groups:

- `GG_IT_Staff`
- `GG_HR_Staff`
- `GG_Finance_Staff`

Domain Local Security Groups:

- `DL_IT_Modify`
- `DL_HR_Modify`
- `DL_Finance_Modify`

### AGDLP Implementation

The lab uses the AGDLP model:

**Accounts → Global Groups → Domain Local Groups → Permissions**

Group membership was configured as follows:

| Global Group | Domain Local Group |
|---|---|
| GG_IT_Staff | DL_IT_Modify |
| GG_HR_Staff | DL_HR_Modify |
| GG_Finance_Staff | DL_Finance_Modify |

This structure allows permissions to be assigned to groups instead of individual user accounts.

## 6. File Sharing and Access Control

A departmental file structure was created on the domain controller.

```text
C:\CompanyData
├── IT
├── HR
└── Finance
```

The parent directory was shared using the SMB share name:

`CompanyData`

**Network path:**

`\\192.168.10.10\CompanyData`

### Share Permissions

- Authenticated Users: Change and Read.
- Everyone: Removed.

### NTFS Permissions

Departmental folders were configured with separate NTFS permissions.

| Folder | Assigned Security Group | Permission |
|---|---|---|
| IT | DL_IT_Modify | Modify |
| HR | DL_HR_Modify | Modify |
| Finance | DL_Finance_Modify | Modify |

General Users entries were removed from the departmental folder permissions. Required system and administrative permissions were preserved.

The combination of SMB share permissions and NTFS permissions controls the effective access available to users.

## 7. Access Control Testing

The environment was tested by signing into the Windows 11 client using each departmental domain account.

The following results were obtained:

| User | IT Folder | HR Folder | Finance Folder |
|---|---|---|---|
| John Smith | Allowed | Denied | Denied |
| Sarah James | Denied | Allowed | Denied |
| Michael Brown | Denied | Denied | Allowed |

### Test Results

- John Smith successfully accessed the IT folder and created a test file.
- Sarah James successfully accessed the HR folder.
- Michael Brown successfully accessed the Finance folder.
- Each user was denied access to the other two departmental folders.

These tests demonstrated that the configured group memberships and NTFS permissions were enforcing departmental access restrictions as intended.

## 8. Domain Connectivity and Authentication

The Windows 11 Pro client was successfully joined to the `edwardtech.local` domain.

Connectivity and authentication were tested through:

- Successful communication between the client and domain controller.
- Successful domain join.
- Successful domain user sign-ins.
- Successful access to authorized departmental resources.
- Denied access to unauthorized departmental resources.

## 9. Virtual Machine Snapshots

After completing and testing the baseline configuration, VirtualBox snapshots were created for both virtual machines.

| Virtual Machine | Snapshot Name |
|---|---|
| ET-DC01 | AD-DC01-Initial-Working-State |
| ET-CLIENT01 | AD-CLIENT01-Initial-Working-State |

These snapshots preserve the initial working configuration and provide recovery points before additional IAM enhancements are implemented.

## 10. Planned IAM Enhancements

The next stages of this project will expand the environment beyond its initial Active Directory configuration.

Planned improvements:

1. **PowerShell Identity Lifecycle Automation:** Implement Joiner-Mover-Leaver (JML) processes for creating, modifying, disabling, and managing user accounts.
2. **Least-Privilege Administration:** Explore delegated administration and restricted administrative privileges.
3. **Group Policy Security:** Configure password policies, account lockout policies, and other security settings.
4. **Advanced Auditing:** Enable and review Active Directory security auditing and identity-related events.
5. **Hybrid Identity:** Explore Microsoft Entra ID integration as a future enhancement, subject to available hardware and resources.

These enhancements are planned and have not yet been implemented in the baseline environment.

---

**Project Owner:** Edward Technologies Lab  
**Documentation:** Baseline Configuration v1.0
