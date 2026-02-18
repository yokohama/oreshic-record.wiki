# \[freerdp2\] Kaliからリモートデスクトップ接続

**Date:** 2023-04-20 10:12:25

rdesktopの開発が終了していたので、freerdp2に移行。

```
$ sudo apt install freerdp2-dev
```

接続。キーボートタイプは、en-us。

```
$ xfreerdp /u:ユーザー名 /p:パスワード /kbd:0x00050409 /v:接続先IP
```

キーボードの種類の確認方法

```
$ xfreerdp /kbd-list | grep US
```
