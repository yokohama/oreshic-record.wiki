# NFS: 公開している共有の一覧

## Message

``showmount`` を使用して NFS サーバーが公開している共有（export）一覧を表示する。  
``-e`` オプションで指定ホストのエクスポート情報を取得する。  
どのディレクトリがどのクライアントに公開されているか確認する際に使用する。

## Command

```bash batch
showmount -e 192.168.1.1
```

## Result

```bash stdout
Export list for 192.168.1.1:
/home *
```

## Tag

nfs
