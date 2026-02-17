
# /etc/shadow用のパスワード生成

## Message

`/etc/shadow` に設定するための `SHA-512` パスワードハッシュを生成するコマンド。
権限昇格後に `/etc/shadow` を直接編集できる状況で、自分が知っているパスワードを有効化するために使用する。
shadow 書き込み可能な状況で root パスワードを差し替える用途で使われる。

## Command

```bash batch
mkpasswd -m sha-512 hoge
```

## Result

```bash stdout
$6$ZmatxO2wRjbzmK3S$uoRVYpFIx/oTozG/6HpPbJhg1RMv.Nacn8S6dyT32Greb71h2H1Cvg2a9drnOEYwjAhz7oLrTMniUQk9RYDJi/
```

## Tag

shadow
