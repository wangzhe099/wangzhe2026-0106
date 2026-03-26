#!/bin/bash
# 设置 SSH 密钥认证

# 创建 .ssh 目录（如果不存在）
mkdir -p ~/.ssh
chmod 700 ~/.ssh

# 添加公钥到 authorized_keys
echo "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDk4UAgcGCjP2QPjgWqmYAPwFjSLnVmQWZ+eXZqb1CrU1i0Kb3V2b9gHbnPRlJ4fFXSXMgsG4BbZFFgOTDDWVZR27Y4cjKQ9cE9YV0DTJ0Co1jPkM9KzIPKu6FYqaBnefKGyxl7A8gdGZKaJzbSTN0Uvq+cZqMPlAiPNMKX4CMKLgDpG2SB+29bIcmCxDa6EAEUEWwRVZS9Oy49zCV1IdkNAdsmGtdF2U4/iiqJiGMLBqHNJ4pL851EKJLQwrwuOiiHz3kaJ6BnEStA3iJtrUeUZu9QrSTQ3M8DOxNBgLjvBSiOzOwWsOborn+IxM2N3Jnm5X4Oj+0Kmr7NFFHTq2mr5azr4YZ58CtEh0aiNB/JdlwnNDv8+JV8gySas1ZZte0qKiiY8zplsByaXNMoO3mDI0VhT/BuVrcuIFMVaEGXxaOsFnB5SajGqdnrBLmOvVPlOKNxdvWSSwL94m4ZS+KhfqmkVOFoMv7wPz2t0aap6/+tc2vuKEjAZT5hrN3bWNog2flvCZqk5u+vKPXjoxDLBgkBpfIEzqZBe3O3LnpFoRE/w6Ow+WE1TqPpl48Sr//FntOZBmSgQcEF7JDqi0jAOc05b/Xre1x86YvJWxY8pcOIR/wpPQWiohnfx1dOb6tAlpELm1tXOcKV3RBUQ9wwePsx/Gxs1BG4jsDSXYS2Kw== 13942493@qq.com" >> ~/.ssh/authorized_keys

# 设置正确的权限
chmod 600 ~/.ssh/authorized_keys

# 验证
echo "SSH 密钥配置完成！"
echo "已添加的密钥:"
tail -1 ~/.ssh/authorized_keys
