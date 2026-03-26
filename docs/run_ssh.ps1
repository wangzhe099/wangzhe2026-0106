$password = ConvertTo-SecureString "Yuxin@1217" -AsPlainText -Force
$credential = New-Object System.Management.Automation.PSCredential ("root", $password)

Write-Host "1. 停止 Python 服务..." -ForegroundColor Yellow
$session = New-SSHSession -ComputerName 47.108.191.241 -Credential $credential -AcceptKey
Invoke-SSHCommand -SessionId $session.SessionId -Command "pkill -9 python 2>/dev/null; systemctl stop python* 2>/dev/null"
Remove-SSHSession -SessionId $session.SessionId

Write-Host "2. 停止 Nginx 服务..." -ForegroundColor Yellow
$session = New-SSHSession -ComputerName 47.108.191.241 -Credential $credential -AcceptKey
Invoke-SSHCommand -SessionId $session.SessionId -Command "systemctl stop nginx 2>/dev/null; /usr/local/nginx/sbin/nginx -s stop 2>/dev/null"
Remove-SSHSession -SessionId $session.SessionId

Write-Host "3. 清理配置文件..." -ForegroundColor Yellow
$session = New-SSHSession -ComputerName 47.108.191.241 -Credential $credential -AcceptKey
Invoke-SSHCommand -SessionId $session.SessionId -Command "rm -f /etc/nginx/sites-enabled/* /etc/nginx/conf.d/*.conf /usr/local/nginx/conf/nginx.conf"
Remove-SSHSession -SessionId $session.SessionId

Write-Host "4. 上传新配置..." -ForegroundColor Yellow
$session = New-SSHSession -ComputerName 47.108.191.241 -Credential $credential -AcceptKey
$config = @"
server {
    listen 80;
    server_name www.wangzhe099.xyz wangzhe099.xyz;
    return 301 https://`$server_name`$request_uri;
}

server {
    listen 443 ssl http2;
    server_name www.wangzhe099.xyz wangzhe099.xyz;
    root /var/www/html;
    index index.html;

    location / {
        try_files `$uri `$uri/ /index.html;
    }

    location ~* \.(js|css|png|jpg|jpeg|gif|ico|svg)$ {
        expires 30d;
        add_header Cache-Control "public";
    }
}
"@
Invoke-SSHCommand -SessionId $session.SessionId -Command "echo '$config' > /etc/nginx/sites-available/default"
Invoke-SSHCommand -SessionId $session.SessionId -Command "ln -sf /etc/nginx/sites-available/default /etc/nginx/sites-enabled/default"
Remove-SSHSession -SessionId $session.SessionId

Write-Host "5. 测试并启动 Nginx..." -ForegroundColor Yellow
$session = New-SSHSession -ComputerName 47.108.191.241 -Credential $credential -AcceptKey
Invoke-SSHCommand -SessionId $session.SessionId -Command "nginx -t"
Invoke-SSHCommand -SessionId $session.SessionId -Command "systemctl start nginx && systemctl enable nginx"
Invoke-SSHCommand -SessionId $session.SessionId -Command "systemctl status nginx --no-pager | head -10"
Remove-SSHSession -SessionId $session.SessionId

Write-Host "完成!" -ForegroundColor Green
