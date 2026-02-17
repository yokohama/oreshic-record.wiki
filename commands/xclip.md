# クリップボードの中身の確認

## Message

``xclip`` を使用してクリップボードの内容や利用可能なデータ形式（ターゲット）を確認する。  
``-o`` で出力、``-selection clipboard`` でクリップボード領域を指定する。  
``-t TARGETS`` を指定すると、現在クリップボードに格納されているデータの MIME タイプ一覧を表示できる。  
画像やテキストなど、どの形式で保持されているかを確認する際に使用する。

## Command

```bash batch
xclip -o -selection clipboard -t TARGETS
```

## Result

```bash stdout
TIMESTAMP
TARGETS
MULTIPLE
SAVE_TARGETS
image/png
image/bmp
image/x-bmp
image/x-MS-bmp
image/x-icon
image/x-ico
image/x-win-bitmap
image/vnd.microsoft.icon
application/ico
image/ico
image/icon
text/ico
image/tiff
image/jpeg
```

## Tag

{none}
