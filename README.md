RAIZED CYBER — Windows Security Auditor
Overview

RAIZED CYBER Windows Security Auditor is a defensive Windows system-auditing toolkit designed for authorized security assessments.

It collects security-relevant information about a Windows system, organizes the results, and automatically saves the audit into a timestamped .txt report.

Features
System and OS information
CPU and RAM information
BIOS and motherboard details
Disk and storage information
Network configuration
Active network connections
Listening ports
Running processes
Windows services
Local user accounts
Local administrator membership
User/group information
Windows Firewall status
Microsoft Defender status
Installed Windows updates
Startup applications
Scheduled tasks
System uptime
Connected USB devices
Recent security-event summary
Automatic TXT report generation
Report Output

Reports are automatically stored in the Reports folder next to the BAT file.

RAIZED-CYBER-AUDITOR/
│
├── SecurityAuditor.bat
│
└── Reports/
    └── Security_Audit_YYYY-MM-DD_HH-MM-SS.txt

    
Requirements
Windows 10 or Windows 11
Command Prompt
PowerShell
Appropriate permissions for certain system information

No Python installation is required if you are using the BAT version.

Usage
Download or copy the toolkit to your authorized Windows test machine.
Open the folder containing SecurityAuditor.bat.
Run the BAT file.
Allow the audit to complete.
Open the generated file inside the Reports folder.

Example:

SecurityAuditor.bat
        ↓
System Enumeration
        ↓
Security Checks
        ↓
Report Generation
        ↓
Reports/Security_Audit_....txt
Authorization

IMPORTANT: This toolkit is intended for authorized defensive security assessments only.

Use it only on:

Your own computer
Laboratory machines
Company systems where you have explicit authorization
Systems specifically provided for security testing

Do not deploy it on another person's computer without permission.

Privacy & Safety

The toolkit is designed for system auditing and does not intentionally collect:

Passwords
Browser saved passwords
Authentication tokens
Session cookies
Encryption keys
Private documents
Personal file contents
Purpose

The purpose of RAIZED CYBER Windows Security Auditor is to help security professionals, students, system administrators, and cybersecurity learners understand the security configuration and exposure of an authorized Windows machine.

Disclaimer

The author is not responsible for misuse of this software. The user is responsible for obtaining appropriate authorization before performing any security assessment.
