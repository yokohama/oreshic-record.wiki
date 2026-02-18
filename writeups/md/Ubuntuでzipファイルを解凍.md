# Ubuntuでzipファイルを解凍

**Date:** 2024-02-14 14:57:31

Windowsでzipに圧縮したファイルを普通に解答すると文字化けする。

```
$ unzip hoge.zip
```

正解例

```
$ unzip -O sjis hoge.zip
```
