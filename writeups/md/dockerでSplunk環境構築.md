# dockerでSplunk環境構築

**Date:** 2024-03-29 18:17:18

こちらを参考にしました。

<https://splunk.github.io/docker-splunk/SETUP.html>

### インストールから起動

```
$ docker pull splunk/splunk:latest
```

イメージの確認

```
$ docker images
REPOSITORY                                      TAG                            IMAGE ID       CREATED        SIZE
splunk/splunk                                   latest                         55679cea600a   29 hours ago   2.07GB
```

起動

```
$ docker run -d -p 8000:8000 -p 9997:9997 -p 8089:8089 -e "SPLUNK_START_ARGS=--accept-license" -e "SPLUNK_PASSWORD=password" --name splunk splunk/splunk:latest
```

ステータスの確認

```
$ docker exec -it -u splunk splunk /opt/splunk/bin/splunk status
splunkd is running (PID: 1958).
splunk helpers are running (PIDs: 1959 2077 2184 2240).
```

バージョンの確認

```
$ docker exec -it -u splunk splunk /opt/splunk/bin/splunk version
Splunk 9.0.9 (build 6315942c563f)
```

ブラウザからアクセス（http://localhost:8000）

![](./images/2024_03_5bc91ee5.jpg)

`admin` / `password` でログイン

![](./images/2024_03_09bfe811.jpg)

### Splunkでの受信の設定確認

上記の手順で起動していれば、以下の手順でwebから、9997が開いていることが確認できます。

![](./images/2024_03_3e91119e.jpg) ![](./images/2024_03_9af9f0fa.jpg) ![](./images/2024_03_7b657ae4.jpg)

### Windowsにフォワーダーをインストール

以下から、ダウンロードします。Splunkのアカウント登録が必要です。

<https://www.splunk.com/ja_jp/download/universal-forwarder.html>

ダウンロードした、.msiファイルを使用してインストールを進めます。

![](./images/2024_03_958baee3.jpg)

このままいきます。

![](./images/2024_03_66201afb.jpg) ![](./images/2024_03_1a525bed.jpg)

とりあえず、全て転送してみます。

![](./images/2024_03_d6cd2ddd.jpg)

universal forwarder用のアカウントを作る必要があるので、Usernameは、とりあえず `uf` にしました。パスワードはランダム生成にチェックをいれました。

![](./images/2024_03_09c09ef2.jpg)

デプロイメントサーバーとインデクサーのIPを指定します。今回はAll in Oneなので同じIPでポートはデフォルトのまま。

![](./images/2024_03_83077161.jpg) ![](./images/2024_03_3c7b3eb4.jpg) ![](./images/2024_03_874653c2.jpg) ![](./images/2024_03_6bc133df.jpg)

動いているか確認します。

![](./images/2024_03_3866cfcd.jpg)

### Splunk側の受信設定

![](./images/2024_03_7cbeb7a2.jpg)

![](./images/2024_03_0ecb422d.jpg)

Universal FowarderがインストールされているPCが表示されればOKです。受信したいPCを選択します。

![](./images/2024_03_dcff77f7.jpg)

全て追加します。

![](./images/2024_03_81fcfbd1.jpg)

indexはデフォルトでいってみます。

![](./images/2024_03_95a92356.jpg)

![](./images/2024_03_1ee5fcba.jpg)

成功したっぽいです。

![](./images/2024_03_cccbc299.jpg) ![](./images/2024_03_1559fba0.jpg)
