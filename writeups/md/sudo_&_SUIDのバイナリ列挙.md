# sudo & SUIDのバイナリ列挙

**Date:** 2025-01-09 18:24:11

攻撃対象のOSがLinuxの場合、権限昇格にまずやりたいこと。

#### sudoできるバイナリ一覧

```
$ sudo -l # 自分のパスワードを聞かれる
```

#### ファイルシステム上のSUIDバイナリファイル一覧

```
$ find / -perm -4000 -type f 2>/dev/null
```

からの、[GTFOBins](https://gtfobins.github.io/)
