# Kaliの日本語入力設定

**Date:** 2025-01-15 15:57:42

昔書いたこの記事が古いのでアップデート。ibus-anthyはもう更新されていないみたい。

https://blog.yuhei.yokohama/?p=168

### 下準備

```
$ sudo apt update
$ sudo apt upgrade
```

### 日本語化のパッケージインストール

```
$ sudo apt install -y task-japanese task-japanese-desktop
$ sudo apt install -y fcitx-mozc
```

### 後かだづけ

```
$ sudo apt autoremove
$ sudo apt purge
```

### Input Methodの設定

以下キャプチャーの通りに進めます。

![](./img/s3/2025/01/image-3.png) ![](./img/s3/2025/01/image-1.png) ![](./img/s3/2025/01/image-4.png)

![](./img/s3/2025/01/image-5.png)

![](./img/s3/2025/01/image-6.png)

![](./img/s3/2025/01/image-7.png)

ここで、再起動します。

### 入力切替のキーバインドを、「Control + Space」に変更

![](./img/s3/2025/01/image-8.png)

以下をクリックして、好きなものに変えることが出来ます。

![](./img/s3/2025/01/image-9.png)
