# nvim

## Message

`:T`コマンドを`:D`（Dashboard）に変更し、`,h`をhtopからショートカットヘルプ表示に変更

## Command

```bash batch
# 以下のファイルを編集:
# 1. lua/core/terminal.lua - :T → :D に変更
# 2. lua/plugins/toggleterm.lua - ,h htop行を削除
# 3. lua/yokohama/shortcut-help.lua - 新規作成（中央70%サイズ、編集可能）
# 4. init.lua - shortcut-helpのセットアップ追加
```

## Result

```bash stdout
{none}
```

## Tag

neovim, nvim, shortcut, help, dashboard, toggleterm, config
