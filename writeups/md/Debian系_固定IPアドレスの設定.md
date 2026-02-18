# Debian系 固定IPアドレスの設定

**Date:** 2023-02-03 11:53:56

検証用のRapsberry Pi4に固定IPをふる。

```
/etc/dhcpcd.confをひらき、以下の行を追記する。/etc/network/interfaces.d/にファイルを作り記載する方法は古いみたい。
```

```
interface eht0
static ip_address=192.168.10.100/24
static routers=192.168.10.1 #デフォルトゲートウェイのIPアドレス
static domain_name_servers=8.8.8.8
```

反映と確認

```
$ reboot

$ ip a
```
