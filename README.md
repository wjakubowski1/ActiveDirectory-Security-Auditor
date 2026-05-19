# Active Directory Security Posture Auditor

A custom PowerShell script developed to automate baseline security auditing of a Windows Server and Active Directory domain environment. Designed for SOC analysts and system administrators to quickly identify security gaps.

## What does this script audit?

The script performs three critical security checks and generates a color-coded report directly in the console:

1. **Windows Firewall Status:** Checks if the Domain, Private, and Public firewall profiles are Enabled.
2. **Domain Password Policy:** Retrieves key settings, specifically the Minimum Password Length, Password History Count, and if Complexity Requirements are enforced.
3. **Domain Admins Group:** Lists all highly privileged accounts currently in the 'Domain Admins' group and provides a total count.

## Technologies Used
* **Language:** PowerShell 5.x / 7.x
* **Modules:** `ActiveDirectory`, `NetSecurity`
* **Target Environment:** Windows Server 2025 Standard (Homelab Domain Controller)

## Usage

1. Log in to the Windows Server (Domain Controller).
2. Open PowerShell ISE or Terminal as Administrator.
3. Run the script:
   ```powershell
   .\AD-Security-Auditor.ps1
