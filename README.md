# Linux Web Server Setup Project

## Overview
This project contains a PowerShell script (`Setup-WebServer.ps1`) that automates the setup of an Apache web server on Linux. It opens firewall ports, starts the service, and creates web content.

## Requirements
- Amazon Linux 2 EC2 instance (or other Linux OS)
- PowerShell installed on Linux
- AWS EC2 access

## How to Run
1. Copy `Setup-WebServer.ps1` to your Linux instance.
2. Open PowerShell on the Linux instance.
3. Run the script:
   ```powershell
   ./Setup-WebServer.ps1
