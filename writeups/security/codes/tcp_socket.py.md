# Python 生ソケットによるTCPクライアントとTCPサーバー

## Message
`socket` モジュールで最小構成のTCPクライアントとサーバーを書く例。
クライアントは指定ホスト:ポートに接続し、生のHTTP GETリクエストを送って応答を受信する。
基本フローは socket → connect → send → recv → close。

サーバーは指定ポートで待ち受け、接続ごとにスレッドを起こして受信内容を表示する。
基本フローは socket → bind → listen → accept → recv → send → close。

ポイント:
- ネットワークにはバイト列しか流せないため、payloadは `b"..."` で送る
- `recv(4096)` の 4096 は受信最大バイト数。慣例値で、任意でよい

## Code

### クライアント
シンプルなTCPクライアント

```python
import socket

TARGET_HOST = "www.google.com"
TARGET_PORT = 80

# 受信最大バイト数(4KB)。4096は慣例。
# 100でも、1024でも、8192でもなんでもいい。
RECV_BYTE_SIZE = 4096

# ネットワークにはバイトしか流せない。
payload = b"GET / HTTP/1.1\r\nHost: google.com\r\n\r\n"

client = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
client.connect((TARGET_HOST, TARGET_PORT))
client.send(payload)
response = client.recv(RECV_BYTE_SIZE)

print(response.decode())
client.close()
```

ローカルファイルをオープンして、ncに内容を送ることも即席でできる。
（受信側は `nc -lvnp 4444 > out.bin` などで待ち受ける）

```python
import socket

TARGET_HOST = "xx.xx.xx.xx"
TARGET_PORT = 4444

# ファイルをバイナリで開いて全体を読み込む（バイト列）。
# ネットワークにはバイトしか流せないので "rb" で開く。
with open("./target_file", "rb") as f:
    payload = f.read()

client = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
client.connect((TARGET_HOST, TARGET_PORT))
client.sendall(payload)  # 全バイト送り切る
client.close()
```

### サーバー
シンプルなTCPサーバー

```python
import socket
import threading

# 自分のPCの全IP(0.0.0.0)
IP = '0.0.0.0'
PORT = 4444

# 待ちキューの数
BACKLOG = 5


def main():
    server = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    server.bind((IP, PORT))
    server.listen(BACKLOG)
    print(f'[*] Listening on {IP}:{PORT}')

    while True:
        client, address = server.accept()
        print(f'[*] Accepted connection from {address[0]}:{address[1]}')
        client_handler = threading.Thread(target=handle_client, args=(client,))
        client_handler.start()


def handle_client(client_socket):
    with client_socket as sock:
        request = sock.recv(1024)
        print(f'[*] Received: {request.decode("utf-8")}')
        sock.send(b'OK')


if __name__ == '__main__':
    main()
```

## Tag

python, socket, tcp, network, client, server, threading, http, nc, raw
