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

![](./img/s3/2024/03/範囲を選択_142.jpg)

`admin` / `password` でログイン

![](./img/s3/2024/03/範囲を選択_143-1024x292.jpg)

### Splunkでの受信の設定確認

上記の手順で起動していれば、以下の手順でwebから、9997が開いていることが確認できます。

![](./img/s3/2024/03/範囲を選択_144.jpg) ![](./img/s3/2024/03/範囲を選択_145.jpg) ![](./img/s3/2024/03/範囲を選択_146-1024x229.jpg)

### Windowsにフォワーダーをインストール

以下から、ダウンロードします。Splunkのアカウント登録が必要です。

<https://www.splunk.com/ja_jp/download/universal-forwarder.html>

ダウンロードした、.msiファイルを使用してインストールを進めます。

![](./img/s3/2024/03/範囲を選択_149.jpg)

このままいきます。

![](./img/s3/2024/03/範囲を選択_150.jpg) ![](./img/s3/2024/03/範囲を選択_151.jpg)

とりあえず、全て転送してみます。

![](./img/s3/2024/03/範囲を選択_152.jpg)

universal forwarder用のアカウントを作る必要があるので、Usernameは、とりあえず `uf` にしました。パスワードはランダム生成にチェックをいれました。

![](./img/s3/2024/03/範囲を選択_153.jpg)

デプロイメントサーバーとインデクサーのIPを指定します。今回はAll in Oneなので同じIPでポートはデフォルトのまま。

![](./img/s3/2024/03/範囲を選択_154.jpg) ![](./img/s3/2024/03/範囲を選択_155.jpg) ![](./img/s3/2024/03/範囲を選択_156.jpg) ![](./img/s3/2024/03/範囲を選択_157.jpg)

動いているか確認します。

![](./img/s3/2024/03/範囲を選択_158.jpg)

### Splunk側の受信設定

![](./img/s3/2024/03/範囲を選択_159.jpg)

![](./img/s3/2024/03/範囲を選択_161.jpg)

Universal FowarderがインストールされているPCが表示されればOKです。受信したいPCを選択します。

![](./img/s3/2024/03/範囲を選択_163-1024x394.jpg)

全て追加します。

![](./img/s3/2024/03/範囲を選択_164.jpg)

indexはデフォルトでいってみます。

![](./img/s3/2024/03/範囲を選択_165.jpg)

![](./img/s3/2024/03/範囲を選択_166.jpg)

成功したっぽいです。

![](./img/s3/2024/03/範囲を選択_167-1024x343.jpg) ![](./img/s3/2024/03/範囲を選択_168-1024x572.jpg)
