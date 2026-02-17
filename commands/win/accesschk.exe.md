# サービスに付与されている自分の権限の確認

## Message

``accesschk.exe`` を使用してサービスに対する現在ユーザーの有効権限を確認する。  
``-v`` は詳細表示、``-u`` はユーザー、``-w`` は書き込み権限、``-c`` はサービスを対象にする。  
サービスの操作権限（例：``SERVICE_ALL_ACCESS``）の有無を確認する際に使用する。

## Command

```ps1 batch
accesschk.exe -vuwc wisvc
```

## Result

```ps1 stdout
Accesschk v6.15 - Reports effective permissions for securable objects       
Copyright (C) 2006-2022 Mark Russinovich
Sysinternals - www.sysinternals.com

wisvc
  Medium Mandatory Level (Default) [No-Write-Up]
  RW NT AUTHORITY\SYSTEM
        SERVICE_ALL_ACCESS
```

## Tag

{none}

# ディレクトリに付与されている自分の権限の確認

## Message

``accesschk.exe`` でディレクトリに対する有効権限を確認する。  
``-u`` はユーザー、``-w`` は書き込み権限、``-d`` はディレクトリを対象にする。  
指定ユーザーが対象パスに対して読み書き可能かを確認する際に使用する。

## Command

```ps1 batch
accesschk.exe -uwd hoge C:\Users\Public\
```

## Result

```ps1 stdout
Accesschk v6.15 - Reports effective permissions for securable objects
Copyright (C) 2006-2022 Mark Russinovich
Sysinternals - www.sysinternals.com

RW C:\Users\Public
```

## Tag

{none}

# レジストリキーに付与されている自分の権限の確認

## Message

``accesschk.exe`` でレジストリキーに対する有効権限を確認する。  
``-k`` はレジストリキーを対象にし、``-u`` はユーザー、``-w`` は書き込み権限、``-v`` は詳細表示。  
``/accepteula`` を指定すると初回実行時のEULA確認を自動承認する。  
レジストリキーへの書き込みや変更権限の有無を確認する際に使用する。

## Command

```ps1 batch
accesschk.exe /accepteula -kuwv HKEY_LOCAL_MACHINE\system\currentcontrolset\services\wscsvc\Security
```

## Result

```ps1 stdout
Accesschk v6.15 - Reports effective permissions for securable objects
Copyright (C) 2006-2022 Mark Russinovich
Sysinternals - www.sysinternals.com
```

## Tag

{none}
