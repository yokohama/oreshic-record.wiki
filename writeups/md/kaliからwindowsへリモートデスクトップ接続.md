# kaliからwindowsへリモートデスクトップ接続

**Date:** 2023-04-06 13:11:25

```
$ rdesktop -d WORKGROUP -u Administrator -p hogehoge -k en-us 192.168.100.5
```

| スイッチ      | 説明                       |
|---------------|----------------------------|
| -d            | ドメイン、グループを指定   |
| -u            | ユーザーを指定             |
| -p            | パスワードを指定           |
| -k            | キーボード配列を指定       |
| 192.168.100.5 | リモートデスクトップ先のIP |

### 追記（rdesktopの開発終了。。。）

rdesktopの開発は終了しており、windows10に接続しようとすると、以下のエーラが出る。

```
Failed to initialize NLA, do you have correct Kerberos TGT initialized ?
Failed to connect, CredSSP required by server (check if server has disabled old TLS versions, if yes use -V option).
```

なので、freerdpに移行した。

https://s3.ap-northeast-1.amazonaws.com/blog.yuhei.yokohama/?p=498
