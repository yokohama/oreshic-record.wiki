# sambaに接続

## Message

``smbclient`` を使用して Samba（SMB共有）へ接続する。  
``//IPアドレス/共有名`` の形式で共有を指定し、``-U`` でユーザー名を指定する。  
接続時にパスワード入力が求められるため対話的に動作する。  

## Command

```bash pty
smbclient //$R/profiles -U Anonymous
```

## Result

```bash stdout
Password for [WORKGROUP\Anonymous]:
```

## Tag

smb
