# Python 生ソケットによるUDPクライアントとUDPサーバー

## Message
`socket` モジュールでの最小構成UDPクライアントとサーバーの例。
指定ホスト:ポートへデータグラムを送り、応答を受信する。

TCPとの違い:
- ソケット種別が `SOCK_DGRAM`（TCPは `SOCK_STREAM`）
- コネクションレスなので `connect` 不要。`sendto()` で宛先を指定して送る
- 受信は `recvfrom()` で、データと送信元アドレスの両方が返る

## Code

### クライアント

```python
import socket

target_host = "localhost"
target_port = 4444

# 受信最大バイト数(4KB)。4096は慣例。
# 100でも、1024でも、8192でもなんでもいい。
recv_byte_size = 4096

# ネットワークにはバイトしか流せない。
payload = b"hello world"
# payload = "こんにちは".encode("utf-8")

client = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
client.sendto(payload, (target_host, target_port))

data, address = client.recvfrom(recv_byte_size)

print(data.decode('utf-8'))
print(address)

client.close()
```

### サーバー

## Tag

python, socket, udp, datagram, network, client
