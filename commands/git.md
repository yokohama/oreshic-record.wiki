
# グラフで綺麗にログ表示

## Message

`git` のコミット履歴をツリー構造で視覚的に表示するコマンド。  
`--graph` でブランチの分岐構造を可視化し、`--abbrev-commit` で短縮ハッシュ表示、  
`--pretty=oneline` で1行表示に整形する。  
履歴の流れやマージ構造を確認する際に便利。

## Command

```bash batch
git log --graph --abbrev-commit --pretty=oneline
```

## Result

```bash stdout
* 8c36cb1 TODO作成
* c339ac7 20251112
* 696c382 2025.11.11
* c1c2676 一旦完成
* 5b53dcb リファクタ
* 7f1e872 リファクタ
* bd33949 init
```

## Tag

{none}
