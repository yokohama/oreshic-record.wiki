# rsync 共有一覧の確認

## Message

``rsync`` を使用して公開されている共有モジュール一覧を確認する。  
``--list-only`` を指定することで、接続先の rsync サーバーに存在する共有一覧を表示する。  

## Command

```bash batch
rsync --list-only rsync://xx.xx.xx.xx
```

## Result

```bash stdout

```

## Tag

{none}

# rsync 共有ファイルの取得

## Message

``rsync`` を使用して公開共有からファイルを取得する。  
匿名アクセス可能な共有や誤設定サーバーからの情報取得検証で使用する。

## Command

```bash batch
rsync rsync://10.129.117.229/public/flag.txt .
```

## Result

```bash stdout

```

## Tag

{none}
