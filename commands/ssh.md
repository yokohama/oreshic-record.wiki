# no matching host key type エラー回避

## Message

``ssh`` 接続時に `no matching host key type` エラーが出る場合の回避方法。  
古いサーバーが ``ssh-rsa`` のみをサポートしている場合、  
``-oHostKeyAlgorithms=+ssh-rsa`` を指定することで許可する。  

警告として「post-quantum でない鍵交換アルゴリズム」と表示されるが、  
これは量子耐性がないことへの注意喚起であり、  
古い OpenSSH サーバーとの互換接続時によく発生する。  

恒久対策はサーバー側の OpenSSH をアップグレードすること。

## Command

```bash pty
ssh -oHostKeyAlgorithms=+ssh-rsa user@10.49.169.50
```

## Result

```bash stdout
** WARNING: connection is not using a post-quantum key exchange algorithm.
** This session may be vulnerable to "store now, decrypt later" attacks.
** The server may need to be upgraded. See https://openssh.com/pq.html
```

## Tag
oHostKeyAlgorithms

# sshポートフォワーディング

## Message

- `-N` コマンド入力ではない（トンネル）
- `-f` バックグラウンドで実行
- `-L` 転送設定 {ローカルポート}:{リモートIP}:{リモートポート}

これで、自分の `8080` につなぐと、F/W内のPCの、 `80` に転送される。

## Command

```bash pty
ssh -N -f -L 8080:{F/W内の転送先PCのIP}:80 {user名}@$R
```

## Result

```bash stdout
** WARNING: connection is not using a post-quantum key exchange algorithm.
** This session may be vulnerable to "store now, decrypt later" attacks.
** The server may need to be upgraded. See https://openssh.com/pq.html
user@xx.xx.xx.xx's password: 

```

## Tag
ポート,フォワーディング,port,forward,pivot,ピボット
