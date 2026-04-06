# nvim

## Message

:messagesの出力をバッファで開く機能を追加（j/kで移動、yankでコピー可能に）

## Command

```bash batch
nvim --server /run/user/1000/nvim.32163.0 --remote-send ':lua package.loaded["core.keymaps"] = nil; require("core.keymaps")<CR>'
```

## Result

```bash stdout
{none}
```

## Tag

neovim, messages, keymaps, buffer, lua
