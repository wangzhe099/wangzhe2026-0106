# 安装 SSH 密钥到服务器

$password = "Yuxin@1217"
$hostIp = "47.108.191.241"

Write-Host "开始配置 SSH 密钥..." -ForegroundColor Green

# 读取公钥
$publicKey = Get-Content "C:\Users\Lenovo\.ssh\id_rsa.pub"

Write-Host "公钥内容: $publicKey" -ForegroundColor Cyan

# 创建远程执行脚本
$remoteScript = @"
mkdir -p ~/.ssh
chmod 700 ~/.ssh
echo "$publicKey" >> ~/.ssh/authorized_keys
chmod 600 ~/.ssh/authorized_keys
echo "SSH 密钥配置完成！"
tail -1 ~/.ssh/authorized_keys
"@

Write-Host "`n创建临时脚本..." -ForegroundColor Yellow
$remoteScript | Out-File -FilePath "$env:TEMP\setup_ssh_key.sh" -Encoding UTF8

Write-Host "`n请手动执行以下命令来配置 SSH 密钥：" -ForegroundColor Yellow
Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "方法1: 使用 PowerShell SSH" -ForegroundColor Green
Write-Host "`n  ssh root@$hostIp"
Write-Host "  (输入密码后执行)"
Write-Host "  mkdir -p ~/.ssh && chmod 700 ~/.ssh"
Write-Host "  echo `"$publicKey`" >> ~/.ssh/authorized_keys"
Write-Host "  chmod 600 ~/.ssh/authorized_keys"
Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "方法2: 一行命令" -ForegroundColor Green
Write-Host "`n  ssh root@$hostIp `"mkdir -p ~/.ssh && chmod 700 ~/.ssh && echo '$publicKey' >> ~/.ssh/authorized_keys && chmod 600 ~/.ssh/authorized_keys`""
Write-Host "`n========================================`n" -ForegroundColor Cyan

Write-Host "配置完成后，以后就可以使用密钥连接，无需输入密码！" -ForegroundColor Green
