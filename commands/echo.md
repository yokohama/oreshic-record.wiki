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

# 改行なしでbase64エンコード

## Message

base64はエンコード時に76文字で改行が入る。
これを1行で出したい場合のオプション。

## Command

```bash batch
echo 'こんにちはこんばんはおはようさよならありがとうごめんなさい' | base64 -w0
```

## Result

```bash stdout
こんにちはこんばんはおはようさよならありがとうごめんなさい

```

## Tag

base64,改行
