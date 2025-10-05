# ==========================================
# Setup-WebServer.ps1
# PowerShell script to install Apache, open ports, start the service, create a webpage, and log steps
# ==========================================

$LogFile = "/var/log/setup.log"

# Logging function
function Write-Log($message) {
    $timestamp = (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
    "$timestamp - $message" | Out-File -FilePath $LogFile -Append
    Write-Output "[INFO] $message"
}

Write-Log "Starting web server setup..."

# Step 1: Update system packages
Write-Log "Updating system packages..."
sudo dnf update -y

# Step 2: Install Apache HTTP Server
Write-Log "Installing Apache (httpd)..."
sudo dnf install -y httpd
Write-Log "Apache installed successfully."

# Step 3: Enable and start Apache service
Write-Log "Starting and enabling Apache service..."
sudo systemctl enable httpd --now
Write-Log "Apache service started successfully."

# Step 4: Install firewalld if not installed
Write-Log "Checking if firewalld is installed..."
$firewalldCheck = bash -c "command -v firewall-cmd"
if (-not $firewalldCheck) {
    Write-Log "firewalld not found. Installing..."
    sudo dnf install -y firewalld
    Write-Log "firewalld installed successfully."
} else {
    Write-Log "firewalld already installed."
}

# Step 5: Enable and start firewalld
Write-Log "Enabling and starting firewalld..."
sudo systemctl enable firewalld --now

# Step 6: Open firewall ports 80 (HTTP) and 443 (HTTPS)
Write-Log "Opening port 80 (HTTP) in the firewall..."
sudo firewall-cmd --permanent --add-port=80/tcp

Write-Log "Opening port 443 (HTTPS) in the firewall..."
sudo firewall-cmd --permanent --add-port=443/tcp

Write-Log "Reloading firewall rules..."
sudo firewall-cmd --reload
Write-Log "Firewall configured successfully."

# Step 7: Create a basic web page
"Setup-WebServer.ps1" [readonly] 69L, 2239B                                                                                                                                                     13,1          Top
