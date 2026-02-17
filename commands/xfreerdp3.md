# パスワードなしでRDP接続

## Message

``xfreerdp3`` を使用して RDP 接続を行うコマンド。  
``/v:`` で接続先IPを指定し、``/u:`` でユーザー名を指定する。  
``/p:`` を空にすることでパスワードなしで接続を試行する。  
``/cert:ignore`` で証明書エラーを無視する。  
認証不要設定や弱い認証設定の検証時に使用する。  
GUIセッションを開始するため対話的に動作する。

## Command

```bash pty
xfreerdp3 /v:xx.xx.xx.xx /u:administrator /p: /cert:ignore
```

## Result

```bash stdout

```

## Tag

rdp
