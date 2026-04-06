# nvim

## Message

toggleterm.luaの3カラムターミナル設定変更
- `<leader>b`で3カラムターミナルを呼び出し（タイトル: Terminals）
- `Ctrl+]`のサイクル切り替えに3カラムも含めるよう修正

## Command

```bash batch
nvim --server /run/user/1000/nvim.15100.0 --remote-send ':Lazy reload toggleterm.nvim<CR>'
```

## Result

```bash stdout
{none}
```

## Tag

nvim, toggleterm, terminal, lua, lazy.nvim
