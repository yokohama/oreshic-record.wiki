# WSLからwindowsの画像ファイルを開く（Windowsアプリ）

## Message

WSL上から Windows の ``explorer.exe`` を呼び出して画像ファイルを開く。  
``wslpath -w`` で Linux パスを Windows 形式パスに変換している。  

## Command

```ps1 pty
explorer.exe "$(wslpath -w /tmp/apple.jpg)"
```

## Result

```ps1 stdout

```

## Tag

{none}
