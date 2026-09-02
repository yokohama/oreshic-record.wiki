# WinサービスSDDLの読み方

## 概要
Windowsサービスの**アクセス権(DACL)をSDDL文字列で確認**する方法。
`DC`(SERVICE_CHANGE_CONFIG) を自分の該当SIDが持っていれば、`sc config <名前> binpath= ...` で乗っ取れる可能性がある。

## 実行コマンド

```bat
sc.exe sdshow <サービス名>
```
出力例：
```bat
D:(A;;CCLCSWRPWPDTLOCRRC;;;SY)(A;;CCDCLCSWRPWPDTLOCRSDRCWDWO;;;BA)(A;;CCLCSWLOCRRC;;;IU)(A;;CCLCSWLOCRRC;;;SU)
```

## 読み方

### 全体構造
```
D:(ACE1)(ACE2)(ACE3)(ACE4)
```
- `D:` = **DACL**（Discretionary Access Control List／随意アクセス制御リスト）
- `(...)` = **ACE**（Access Control Entry／アクセス制御エントリ）1件

上記の例は DACL で、**4つのACE**が定義されている（SY / BA / IU / SU 向け）。

### ACEの構造
```
(A;;CCLCSWRPWPDTLOCRRC;;;SY)
 │ │ │                    └ 対象SID
 │ │ │
 │ │ └── 権限
 │ │ 
 │ └ フラグ（サービスでは空）
 │ 
 └ ACEタイプ（A = Allow / D = Deny）
```

完全な形は `(type;flags;rights;object_guid;inherit_guid;account_sid)`。
サービスでは flags と guid 2つは空なので `;;` が続く。

- **ACEタイプ** = `A` ならAllow、 `D` ならDeny
- **権限**      = 2文字ずつに分解して下の「権限リスト」で引く
- **対象SID**   = 下の「シンボル(SID)リスト」で引く

---

### 権限リスト（2文字コード）

#### サービス固有の権限
| コード | 意味 | privescでの重要度 |
|-------|------|------------------|
| `CC` | SERVICE_QUERY_CONFIG（設定の読み取り） | |
| **`DC`** | **SERVICE_CHANGE_CONFIG（設定の変更＝binpath書換え）** | ★最重要 |
| `LC` | SERVICE_QUERY_STATUS（状態の読み取り） | |
| `SW` | SERVICE_ENUMERATE_DEPENDENTS（依存の列挙） | |
| `RP` | SERVICE_START（開始） | ○(発火に使える) |
| `WP` | SERVICE_STOP（停止） | ○(再起動に使える) |
| `DT` | SERVICE_PAUSE_CONTINUE（一時停止/再開） | |
| `LO` | SERVICE_INTERROGATE（問い合わせ） | |
| `CR` | SERVICE_USER_DEFINED_CONTROL（ユーザー定義制御） | |

#### 標準権限（オブジェクト共通）
| コード | 意味 | privescでの重要度 |
|-------|------|------------------|
| `SD` | DELETE（削除） | |
| `RC` | READ_CONTROL（ACLの読み取り） | |
| **`WD`** | **WRITE_DAC（ACL自体を書換え）** | ★(実質乗っ取り可) |
| **`WO`** | **WRITE_OWNER（所有者変更）** | ★(実質乗っ取り可) |
| `GA` | GENERIC_ALL（全権） | ★ |

> **注意**：`WD` は文脈で意味が変わる。
> - **権限フィールド**に出た `WD` = WRITE_DAC
> - **SIDフィールド**に出た `WD` = Everyone
> 出てくる位置（3番目の権限欄か、末尾のSID欄か）で判別する。

---

### シンボル(SID)リスト（対象＝誰向けのACEか）

| コード | 対象 |
|-------|------|
| `SY` | NT AUTHORITY\SYSTEM（Local System） |
| `BA` | BUILTIN\Administrators |
| `BU` | BUILTIN\Users |
| `AU` | NT AUTHORITY\Authenticated Users |
| `WD` | Everyone（World）※SID欄の場合 |
| `IU` | Interactive（対話ログオン中のユーザー） |
| `SU` | Service（サービスとして動くプロセス） |
| `LS` | NT AUTHORITY\LocalService |
| `NS` | NT AUTHORITY\NetworkService |
| `CO` | CREATOR OWNER |
| `PU` | BUILTIN\Power Users |

## Tag
sddl,dacl,win,権限,sc,sdshow,sid,ace
