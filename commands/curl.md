# linpeasの実行(オンザフライ)

## Message

{none}

## Command

```bash batch
curl -L https://github.com/peass-ng/PEASS-ng/releases/latest/download/linpeas.sh | sh
```

## Result

```bash stdout
{none}
```

## Tag

{none}

# curlのベーシック認証

## Message

`-u ユーザー名:パスワード` の形式

## Command

```bash batch
curl -u offsec:elite 192.168.162.46:242
```

## Result

```bash stdout
﻿<center><pre>Qui e nuce nuculeum esse volt, frangit nucem!</pre></center>
```

## Tag

basice,ベーシック

# リダイレクト先まで追跡

## Message

一発目で、300番台が返ってきた場合は、 `-L` でリダイレクト先まで確認できる。

## Command

```bash batch
curl -L http://example.com
```

## Result

```bash stdout
<!doctype html><html lang="en"><head><title>Example Domain</title><link rel="icon" href="data:,"><meta name="viewport" content="width=device-width, initial-scale=1"><style>body{background:#eee;width:60vw;margin:15vh auto;font-family:system-ui,sans-serif}h1{font-size:1.5em}div{opacity:0.8}a:link,a:visited{color:#348}</style></head><body><div><h1>Example Domain</h1><p>This domain is for use in documentation examples without needing permission. Avoid use in operations.</p><p><a href="https://iana.org/domains/example">Learn more</a></p></div></body></html>

```

## Tag

リダイレクト
