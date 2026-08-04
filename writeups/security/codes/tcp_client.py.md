# Python 生ソケットによるTCPクライアント

## Message
`socket` モジュールで最小構成のTCPクライアントを書く例。
指定ホスト:ポートに接続し、生のHTTP GETリクエストを送って応答を受信する。
ソケットの基本フロー（socket → connect → send → recv → close）のメモ。

ポイント:
- ネットワークにはバイト列しか流せないため、payloadは `b"..."` で送る
- `recv(4096)` の 4096 は受信最大バイト数。慣例値で、任意でよい

## Code

```python
import socket

target_host = "www.google.com"
target_port = 80

# 受信最大バイト数(4KB)。4096は慣例。
# 100でも、1024でも、8192でもなんでもいい。
recv_byte_size = 4096

# ネットワークにはバイトしか流せない。
payload = b"GET / HTTP/1.1\r\nHost: google.com\r\n\r\n"

client = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
client.connect((target_host, target_port))
client.send(payload)
response = client.recv(recv_byte_size)

print(response.decode())
client.close()
```

ローカルファイルをオープンして、ncに内容を送ることも即席でできる。
（受信側は `nc -lvnp 4444 > out.bin` などで待ち受ける）

```python
import socket

target_host = "xx.xx.xx.xx"
target_port = 4444

# ファイルをバイナリで開いて全体を読み込む（バイト列）。
# ネットワークにはバイトしか流せないので "rb" で開く。
with open("./target_file", "rb") as f:
    payload = f.read()

client = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
client.connect((target_host, target_port))
client.sendall(payload)  # 全バイト送り切る
client.close()
```

## Tag

python, socket, tcp, network, client, http, nc
