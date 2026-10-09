# 初回によく使う

## Message

`-sV`    : 詳細モード
`-Pn`    : ping無視
`-sC`    : デフォルトスクリプト実行
`-n`     : DNS名前解決しない
`-T4`    : 高速
`--open` : 空いてるものだけ対象

## Command

```bash batch
rustscan -a 192.168.137.58 -- -sV -Pn -sC -n -T4 --open
```

## Result

```bash stdout
Open 192.168.137.58:21
Open 192.168.137.58:22
Open 192.168.137.58:80
Open 192.168.137.58:111
Open 192.168.137.58:139
Open 192.168.137.58:445
Open 192.168.137.58:3306
Open 192.168.137.58:33060
・・・(省略)・・・
NSE: Loaded 157 scripts for scanning.
NSE: Script Pre-scanning.
NSE: Starting runlevel 1 (of 3) scan.
Initiating NSE at 11:06
Completed NSE at 11:06, 0.00s elapsed
NSE: Starting runlevel 2 (of 3) scan.
Initiating NSE at 11:06
Completed NSE at 11:06, 0.00s elapsed
NSE: Starting runlevel 3 (of 3) scan.
Initiating NSE at 11:06
Completed NSE at 11:06, 0.00s elapsed
Initiating SYN Stealth Scan at 11:06
Scanning 192.168.137.58 [8 ports]
Discovered open port 111/tcp on 192.168.137.58
Discovered open port 22/tcp on 192.168.137.58
Discovered open port 139/tcp on 192.168.137.58
Discovered open port 21/tcp on 192.168.137.58
Discovered open port 445/tcp on 192.168.137.58
Discovered open port 3306/tcp on 192.168.137.58
Discovered open port 33060/tcp on 192.168.137.58
Discovered open port 80/tcp on 192.168.137.58
Completed SYN Stealth Scan at 11:06, 0.10s elapsed (8 total ports)
Initiating Service scan at 11:06
Scanning 8 services on 192.168.137.58
Completed Service scan at 11:06, 11.26s elapsed (8 services on 1 host)
NSE: Script scanning 192.168.137.58.
NSE: Starting runlevel 1 (of 3) scan.
Initiating NSE at 11:06
NSE: [ftp-bounce 192.168.137.58:21] PORT response: 500 Illegal PORT command.
NSE Timing: About 99.82% done; ETC: 11:06 (0:00:00 remaining)
Completed NSE at 11:07, 40.54s elapsed
NSE: Starting runlevel 2 (of 3) scan.
Initiating NSE at 11:07
Completed NSE at 11:07, 3.24s elapsed
NSE: Starting runlevel 3 (of 3) scan.
Initiating NSE at 11:07
Completed NSE at 11:07, 0.00s elapsed
Nmap scan report for 192.168.137.58
Host is up, received user-set (0.083s latency).
Scanned at 2026-09-04 11:06:11 JST for 55s

・・・(省略)・・・
```

## Tag

ポート,スキャン
