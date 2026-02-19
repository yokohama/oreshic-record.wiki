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

![](./images/2025_01_292d6115.png) ![](./images/2025_01_4e60f3f2.png) ![](./images/2025_01_805ac11d.png)

![](./images/2025_01_2b03074d.png)

![](./images/2025_01_550b7aad.png)

![](./images/2025_01_e243ce9b.png)

ここで、再起動します。

### 入力切替のキーバインドを、「Control + Space」に変更

![](./images/2025_01_86ad3e7d.png)

以下をクリックして、好きなものに変えることが出来ます。

![](./images/2025_01_23f62bc5.png)
