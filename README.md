# Web Server Setup Automation (Windows & Linux)
## Overview
This project contains PowerShell scripts to automate the setup of web servers on **Windows** and **Linux**.  

- **Windows:** Installs IIS, opens firewall ports, starts the service, creates web content, and logs all actions.  
- **Linux:** Installs Apache (`httpd`), opens firewall ports, starts the service, creates web content, and logs all actions.

---
## Requirements

### Linux
- Amazon Linux 2 EC2 instance (or other Linux OS)
- PowerShell installed on Linux
- AWS EC2 access

### Windows
- Windows Server 2019 / 2022 or Windows 10+  
- PowerShell 5.1 or higher  
- Administrator privileges

---

## How to Run

### Linux Apache
1. Copy `Setup-WebServer.ps1` to your Linux instance.
2. Open PowerShell on the Linux instance.
3. Run the script:
   ```powershell
   ./Setup-WebServer.ps1

### Windows IIS

1. Copy `setup-iis.ps1` to your Windows machine.  
2. Open **PowerShell as Administrator**.  
3. Navigate to the script folder:
   ```powershell
   cd C:\path\to\script
4. Run the script:
   ```powershell
   .\setup-iis.ps1
