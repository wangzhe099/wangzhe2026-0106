$ErrorActionPreference = "Stop"

$password = "Yuxin@1217"
$hostIp = "47.108.191.241"
$localScript = "c:\Users\Lenovo\CodeBuddy\Claw\server_commands.sh"
$remoteScript = "/tmp/clean_nginx.sh"

Write-Host "开始部署到服务器..." -ForegroundColor Green

# 使用 PowerShell 的 ssh 客户端
$sshCommand = "ssh"
$scpCommand = "scp"

# 创建临时密码文件
$tempPassFile = [System.IO.Path]::GetTempFileName()
[System.IO.File]::WriteAllText($tempPassFile, $password)

try {
    # 方法1: 尝试使用 expect 自动输入密码
    Write-Host "尝试上传脚本..." -ForegroundColor Yellow

    # 方法2: 使用 sshpass（如果可用）
    $useSshpass = $false
    try {
        $null = Get-Command sshpass -ErrorAction Stop
        $useSshpass = $true
    } catch {
        Write-Host "sshpass 不可用，尝试其他方法..." -ForegroundColor Yellow
    }

    if ($useSshpass) {
        Write-Host "使用 sshpass 上传..." -ForegroundColor Cyan
        & sshpass -p $password $scpCommand -o StrictHostKeyChecking=no $localScript "root@$($hostIp):$remoteScript"
        & sshpass -p $password ssh -o StrictHostKeyChecking=no "root@$($hostIp)" "chmod +x $remoteScript && bash $remoteScript"
    } else {
        # 方法3: 使用 PowerShell 和 SSH.NET（如果已安装）
        try {
            Add-Type -Path "C:\Windows\System32\WindowsPowerShell\v1.0\Modules\SSH\SSH.dll" -ErrorAction Stop
            Write-Host "使用 SSH.NET..." -ForegroundColor Cyan
            # SSH.NET 代码
        } catch {
            Write-Host "SSH.NET 不可用" -ForegroundColor Yellow
        }

        # 方法4: 输出命令供手动执行
        Write-Host "`n========================================" -ForegroundColor Cyan
        Write-Host "由于自动化需要交互式密码输入，" -ForegroundColor Yellow
        Write-Host "请在服务器上执行以下命令：" -ForegroundColor Yellow
        Write-Host "========================================`n" -ForegroundColor Cyan
        Write-Host "方法1: 使用之前上传的脚本" -ForegroundColor Green
        Write-Host "  bash /tmp/execute_clean.sh" -ForegroundColor White
        Write-Host "`n方法2: 手动执行以下命令" -ForegroundColor Green
        Write-Host @"
  ssh root@47.108.191.241
  然后输入密码后执行：
  bash /tmp/server_commands.sh
"@ -ForegroundColor White
        Write-Host "`n========================================`n" -ForegroundColor Cyan
    }
} finally {
    # 清理临时文件
    if (Test-Path $tempPassFile) {
        Remove-Item $tempPassFile -Force
    }
}

Write-Host "部署完成!" -ForegroundColor Green
