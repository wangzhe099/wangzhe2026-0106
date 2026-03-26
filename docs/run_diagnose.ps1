# 上传并执行诊断脚本

Write-Host "上传诊断脚本..." -ForegroundColor Yellow
scp -i "C:\Users\Lenovo\.ssh\aliyun_key" "c:\Users\Lenovo\CodeBuddy\Claw\diagnose.sh" root@47.108.191.241:/tmp/diagnose.sh

Write-Host "执行诊断..." -ForegroundColor Yellow
ssh -i "C:\Users\Lenovo\.ssh\aliyun_key" root@47.108.191.241 "chmod +x /tmp/diagnose.sh && bash /tmp/diagnose.sh"
