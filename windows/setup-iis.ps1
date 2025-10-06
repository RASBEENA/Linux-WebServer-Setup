# setup-iis.ps1
# -----------------------------------------
# Purpose: Install and configure IIS Web Server on Windows
# Works on: Windows Server 2012/2016/2019/2022 & Windows 10/11
# -----------------------------------------

# ========================
# Configuration Variables
# ========================
$logFile = "C:\Logs\setup.log"
$webFolder = "C:\WebContent"
$indexFile = "$webFolder\index.html"

# ========================
# Helper Function
# ========================
function Write-Log {
    param ([string]$Message)
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $logMessage = "[$timestamp] $Message"
    Write-Host $logMessage
    # Create log folder if not exists
    if (!(Test-Path "C:\Logs")) {
        New-Item -Path "C:\Logs" -ItemType Directory | Out-Null
        Add-Content -Path $logFile -Value "[$timestamp] Created log directory: C:\Logs"
    }
    Add-Content -Path $logFile -Value $logMessage
}

# ========================
# Script Execution
# ========================
Write-Log "=== Starting Web Server Setup ==="

# Step 1: Install IIS
Write-Log "Installing IIS Web Server..."
try {
    # Detect if Windows Server or Windows 10/11
    $isServer = (Get-CimInstance Win32_OperatingSystem).ProductType -eq 3

    if ($isServer) {
        Write-Log "Detected Windows Server. Installing IIS using Install-WindowsFeature..."
        Import-Module ServerManager
        Install-WindowsFeature -Name Web-Server -IncludeManagementTools -ErrorAction Stop
        Write-Log "IIS installed successfully (Server)."
    } else {
        Write-Log "Detected Windows 10/11. Installing IIS using Enable-WindowsOptionalFeature..."
        Enable-WindowsOptionalFeature -Online -FeatureName IIS-WebServerRole -All -NoRestart
        Enable-WindowsOptionalFeature -Online -FeatureName IIS-WebServerManagementTools -All -NoRestart
        Write-Log "IIS installed successfully (Windows 10/11)."
    }
} catch {
    Write-Log "Error installing IIS: $($_.Exception.Message)"
    exit 1
}

# Step 2: Open port 80 in firewall
Write-Log "Opening port 80 in Windows Firewall..."
try {
    if (-not (Get-NetFirewallRule -DisplayName "Allow HTTP" -ErrorAction SilentlyContinue)) {
        New-NetFirewallRule -DisplayName "Allow HTTP" -Direction Inbound -Protocol TCP -LocalPort 80 -Action Allow | Out-Null
        Write-Log "Port 80 opened successfully."
    } else {
        Write-Log "Firewall rule for port 80 already exists."
    }
} catch {
    Write-Log "Error opening port 80: $($_.Exception.Message)"
}

# Step 3: Start IIS service
Write-Log "Starting IIS service..."
try {
    Start-Service -Name W3SVC
    Set-Service -Name W3SVC -StartupType Automatic
    Write-Log "IIS service started successfully."
} catch {
    Write-Log "Error starting IIS service: $($_.Exception.Message)"
}

# Step 4: Create web content folder
Write-Log "Creating web content folder..."
if (!(Test-Path $webFolder)) {
    New-Item -Path $webFolder -ItemType Directory | Out-Null
    Write-Log "Created folder: $webFolder"
} else {
    Write-Log "Folder already exists: $webFolder"
}

# Step 5: Create basic index.html file
Write-Log "Creating index.html..."
$htmlContent = @"
<!DOCTYPE html>
<html>
<head>
<title>PowerShell Web Server</title>
</head>
<body>
<h1>Hello from PowerShell on Windows (IIS)!</h1>
</body>
</html>
"@
Set-Content -Path $indexFile -Value $htmlContent -Encoding UTF8
Write-Log "Created index.html with message."

# Step 6: Set IIS default site path
Write-Log "Configuring IIS to use $webFolder as the web root..."
Import-Module WebAdministration
Set-ItemProperty "IIS:\Sites\Default Web Site" -Name physicalPath -Value $webFolder
Write-Log "IIS Default Web Site now points to $webFolder"

Write-Log "=== Web Server Setup Completed Successfully ==="
