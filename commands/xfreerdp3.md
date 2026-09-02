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

# xfreerdp3でのエラー回避

## Message

以下のようなエラーが出た場合。`/tls:seclevel:0` フラグを追加する。
`/tls:seclevel:0` の代わりに、`sec:rdp` でもいけた。

```
[08:43:43:451] [29878:000074b8] [WARN][com.freerdp.client.x11] - [load_map_from_xkbfile]:     : keycode: 0x5d -> no RDP scancode found
[08:43:43:451] [29878:000074b8] [WARN][com.freerdp.client.x11] - [load_map_from_xkbfile]: MDSW: keycode: 0xcb -> no RDP scancode found
[08:43:43:876] [29878:000074b8] [ERROR][com.freerdp.crypto] - [freerdp_tls_handshake]: BIO_do_handshake failed
[08:43:43:876] [29878:000074b8] [ERROR][com.freerdp.core] - [transport_default_connect_tls]: ERRCONNECT_TLS_CONNECT_FAILED [0x00020008]
```

## Command

```bash pty
xfreerdp3 /v:10.48.189.185 /u:user /p:password321 /cert:ignore /tls:seclevel:0
```

## Result

```bash stdout

```

## Tag

BIO_do_handshake,failed,ERRCONNECT_TLS_CONNECT_FAILED
