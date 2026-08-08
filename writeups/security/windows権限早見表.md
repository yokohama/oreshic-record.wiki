# Windows 権限早見表

`whoami` の結果から「今どの立ち位置にいるか」を判断するための早見表。

## 用語定義

- **ローカル** — その1台のPC内だけの世界。ローカル権限＝そのマシン単体で有効。
- **マシン（マシンアカウント）** — PC自身を表すアカウント（`COMPUTER$`）。ネットワーク上でPCが認証に使う。
- **ドメイン** — Active Directoryで複数PC・ユーザーを一元管理する範囲。ドメイン権限＝組織全体に効く。
- **ネットワーク** — 他のPC・サーバーとやり取りする外側の世界。ローカルとは別に権限が判定される。

## 代表的な whoami の結果

| 表示 | 種類 | 権限レベル |
|------|------|:---:|
| `nt authority\system` | LocalSystem（OS自身） | **最強（ローカル最高位）** |
| `nt authority\local service` | LocalService | 低（ローカルは制限、ネットワークは匿名） |
| `nt authority\network service` | NetworkService | 低〜中（ネットワークではマシンアカウントとして振る舞う） |
| `<コンピュータ名>\administrator` | ローカル管理者 | 高 |
| `<コンピュータ名>\<ユーザー名>` | ローカル一般ユーザー | 低〜中 |
| `<ドメイン名>\administrator` | ドメイン管理者 | **ドメイン全体で最強級** |
| `<ドメイン名>\<ユーザー名>` | ドメイン一般ユーザー | 低〜中 |

## NT AUTHORITY\SYSTEM とは

- Windows の組み込みアカウント（人間ではなく OS 自身が使う）
- **LocalSystem** とも呼ばれる
- ローカルで最高位のアカウント

| 対象 | Administrator | SYSTEM |
|------|:---:|:---:|
| ローカルの管理操作 | ○ | ○ |
| 全ファイル・レジストリへのアクセス | ○ | ○ |
| UAC の制約 | 受ける場合あり | **受けない** |
| 他ユーザーのプロセスへの介入 | 制限あり | **ほぼ制限なし** |

Administrator より上、ローカルでは事実上「神」。

## サービスアカウント系（詳しく）

Web サーバーやサービスを乗っ取ると、よくこれに当たる。

- **`nt authority\local service`** — ローカルではほぼ権限なし。ネットワークでは匿名（anonymous）扱い
- **`nt authority\network service`** — ローカルは制限的だが、ネットワーク上では **マシンアカウント（`COMPUTER$`）** として認証される
- **`iis apppool\<プール名>`** — IIS（Web サーバー）のアプリケーションプール。Web 経由の侵入でよく見る

## ローカル / ドメインの見分け方

- `whoami` が `HOSTNAME\user` → **ローカルアカウント**（そのPC限定）
- `whoami` が `DOMAIN\user` → **ドメインアカウント**（Active Directory 環境）

## 便利な派生コマンド

```powershell
whoami /priv      # 保有している特権（SeImpersonate等）を確認
whoami /groups    # 所属グループを確認
whoami /all       # 全部まとめて
```

特に `whoami /priv` は権限昇格を考えるうえで重要。

## ペンテスト的な読み方

- `system` / `administrator` → **ゴール地点**（もう強い）
- `local service` / `network service` / `iis apppool\...` → **サービスを踏んだ状態。ここから昇格を考えるスタート地点**
- 一般ユーザー → **昇格の余地を探す段階**

## Tag
win,priv,権限,nt,local,administrator,whoami
