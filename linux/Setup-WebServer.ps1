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
$WebFolder = "/var/www/html"
$IndexFile = "$WebFolder/index.html"
Write-Log "Creating web content folder and index.html..."
sudo bash -c "echo 'Hello from PowerShell' > $IndexFile"
Write-Log "index.html created successfully."

# Step 8: Report SELinux status (optional)
$selinuxStatus = bash -c "sestatus"
Write-Log "Current SELinux status:`n$selinuxStatus"

Write-Log "Web server setup completed successfully!"

                                                                                                                                                                                                69,0-1        Bot
