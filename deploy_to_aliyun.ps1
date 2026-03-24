# AliYun Server Deployment Script
# Server: 47.108.191.241

$ErrorActionPreference = "Stop"

# Configuration
$ServerIP = "47.108.191.241"
$SSHPort = "22"
$SSHUser = "root"
$SSHKeyPath = "C:\Users\Lenovo\.ssh\aliyun_key"
$ProjectName = "wangyeban"
$RemoteDir = "/var/www/$ProjectName"
$BuildDir = ".\wangyeban\frontend\dist"

Write-Host "==========================================" -ForegroundColor Green
Write-Host "Deploying to AliYun Server" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Green
Write-Host "Server IP: $ServerIP" -ForegroundColor Yellow
Write-Host "Project: $ProjectName" -ForegroundColor Yellow
Write-Host "==========================================" -ForegroundColor Green

# Check SSH client
Write-Host "`nChecking SSH client..." -ForegroundColor Cyan
$sshAvailable = Get-Command ssh -ErrorAction SilentlyContinue
if (-not $sshAvailable) {
    Write-Host "Error: SSH client not installed." -ForegroundColor Red
    exit 1
}

# Check build files
Write-Host "`nChecking build files..." -ForegroundColor Cyan
if (-not (Test-Path $BuildDir)) {
    Write-Host "Error: Build directory not found: $BuildDir" -ForegroundColor Red
    Write-Host "Please run: cd wangyeban\frontend; npm run build" -ForegroundColor Yellow
    exit 1
}

# Step 1: Check server environment
Write-Host "`nStep 1: Checking server environment..." -ForegroundColor Cyan
$checkServerCommand = @"
echo 'Server connection test'
uname -a
cat /etc/os-release
echo ''
echo 'Checking installed packages...'
which nginx || echo 'Nginx not installed'
which git || echo 'Git not installed'
"@

Write-Host "Connecting to server..." -ForegroundColor Yellow
ssh -i $SSHKeyPath -o StrictHostKeyChecking=no -p $SSHPort "${SSHUser}@${ServerIP}" $checkServerCommand

if ($LASTEXITCODE -ne 0) {
    Write-Host "Error: Cannot connect to server." -ForegroundColor Red
    exit 1
}

# Step 2: Install system dependencies
Write-Host "`nStep 2: Installing system dependencies..." -ForegroundColor Cyan
$installPackagesCommand = @"
apt-get update -y
apt-get install -y nginx git curl wget
mkdir -p /var/www/wangyeban
echo 'System dependencies installed!'
"@

Write-Host "Installing packages..." -ForegroundColor Yellow
ssh -i $SSHKeyPath -o StrictHostKeyChecking=no -p $SSHPort "${SSHUser}@${ServerIP}" $installPackagesCommand

# Step 3: Upload build files
Write-Host "`nStep 3: Uploading build files..." -ForegroundColor Cyan
Write-Host "Uploading $BuildDir to /var/www/wangyeban" -ForegroundColor Yellow

# Upload files using scp
scp -i $SSHKeyPath -o StrictHostKeyChecking=no -P $SSHPort -r "${BuildDir}\*" "${SSHUser}@${ServerIP}:${RemoteDir}/"

if ($LASTEXITCODE -ne 0) {
    Write-Host "Error: File upload failed." -ForegroundColor Red
    exit 1
}

# Step 4: Configure Nginx
Write-Host "`nStep 4: Configuring Nginx..." -ForegroundColor Cyan
$configureNginxCommand = @'
# Backup default config
cp /etc/nginx/sites-available/default /etc/nginx/sites-available/default.backup

# Create new Nginx config
cat > /etc/nginx/sites-available/wangyeban << 'NGINXCONF'
server {
    listen 80;
    server_name _;

    root /var/www/wangyeban;
    index index.html;

    # Gzip compression
    gzip on;
    gzip_vary on;
    gzip_min_length 1024;
    gzip_types text/plain text/css text/xml text/javascript application/x-javascript application/xml+rss application/json application/javascript;

    # Static asset caching
    location ~* \.(jpg|jpeg|png|gif|ico|css|js|svg|woff|woff2|ttf|eot)$ {
        expires 1y;
        add_header Cache-Control "public, immutable";
    }

    # Vue Router support
    location / {
        try_files $uri $uri/ /index.html;
    }

    # Deny access to hidden files
    location ~ /\. {
        deny all;
    }
}
NGINXCONF

# Enable new config
ln -sf /etc/nginx/sites-available/wangyeban /etc/nginx/sites-enabled/
rm -f /etc/nginx/sites-enabled/default

# Test Nginx config
nginx -t

# Restart Nginx
systemctl restart nginx

# Enable Nginx on boot
systemctl enable nginx

echo "Nginx configuration complete!"
'@

Write-Host "Configuring Nginx..." -ForegroundColor Yellow
ssh -i $SSHKeyPath -o StrictHostKeyChecking=no -p $SSHPort "${SSHUser}@${ServerIP}" $configureNginxCommand

# Step 5: Set file permissions
Write-Host "`nStep 5: Setting file permissions..." -ForegroundColor Cyan
$setPermissionsCommand = @"
chown -R www-data:www-data /var/www/wangyeban
chmod -R 755 /var/www/wangyeban
echo 'File permissions set!'
"@

Write-Host "Setting permissions..." -ForegroundColor Yellow
ssh -i $SSHKeyPath -o StrictHostKeyChecking=no -p $SSHPort "${SSHUser}@${ServerIP}" $setPermissionsCommand

# Step 6: Configure firewall
Write-Host "`nStep 6: Configuring firewall..." -ForegroundColor Cyan
$configureFirewallCommand = @"
if command -v ufw >/dev/null 2>&1; then
    ufw allow 80/tcp
    ufw allow 443/tcp
    ufw allow 22/tcp
    echo 'Firewall rules configured!'
else
    echo 'UFW not installed, skipping firewall configuration'
fi
"@

Write-Host "Configuring firewall..." -ForegroundColor Yellow
ssh -i $SSHKeyPath -o StrictHostKeyChecking=no -p $SSHPort "${SSHUser}@${ServerIP}" $configureFirewallCommand

# Complete
Write-Host "`n==========================================" -ForegroundColor Green
Write-Host "Deployment Complete!" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Green
Write-Host "Access URL: http://$ServerIP" -ForegroundColor Yellow
Write-Host "==========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "1. Visit http://$ServerIP in your browser" -ForegroundColor White
Write-Host "2. Configure domain DNS to point to $ServerIP" -ForegroundColor White
Write-Host "3. Configure SSL certificate for HTTPS" -ForegroundColor White
Write-Host ""
