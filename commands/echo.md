# クリップボードの中身を削除

## Message

``echo -n`` で空文字列を出力し、それを ``xclip`` にパイプすることでクリップボードを空にする。  
``-selection clipboard`` は X11 のクリップボード領域を指定する。  
コピー内容の消去や機密情報のクリア時に使用する。

## Command

```bash batch
echo -n | xclip -selection clipboard
```

## Result

```bash stdout

```

## Tag

clip,xclip
# {none}

## Message

{none}

## Command

```bash batch
echo hoge
```

## Result

```bash stdout
hoge

```

## Tag

{none}
