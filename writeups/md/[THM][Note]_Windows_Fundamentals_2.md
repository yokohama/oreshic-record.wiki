# \[THM\]\[Note\] Windows Fundamentals 2

**Date:** 2023-11-24 12:33:27

<https://tryhackme.com/room/windowsfundamentals2x0x>

### Task1

- Attack Boxを起動
- Kaliをvpnに接続
- `xfreerdp /v:<MACHINE_IP> /u:administrator /p:letmein123!`で、RDPに接続

### Task2

####  What is the name of the service that lists Systems Internals as the manufacturer?

- `msconfig` を実行して確認

![](./img/s3/2023/11/範囲を選択_001-19.jpg)

#### Whom is the Windows license registered to?

- Toolsタブから、それっぽいツールをLaunchして確認しましょう。

![](./img/s3/2023/11/範囲を選択_001-20.jpg)

#### What is the command for Windows Troubleshooting?

- 同じくツールのかなから探していく。

####  What command will open the Control Panel? (The answer is  the name of .exe, not the full path)

- googleなどで、コントロールパネルを開くコマンドを調べると早い。

### Task3

#### What is the command to open User Account Control Settings? (The answer is the name of the .exe file, not the full path)

1.  スタートメニューから、User Account Control Settingsを開く
2.  スタートメニュー（もしくは、taskmgr）から、Task Managerを開く
3.  Task Managerで実行されている、User Account Control Settingsの詳細を確認して、実行パスを調べる

### Task4

- Computer Managementと対抗コマンド

![](./img/s3/2023/11/範囲を選択_001-21.jpg)

#### What is the command to open Computer Management? (The answer is the name of the .msc file, not the full path)

- 上記の対抗コマンドの図を参考に、各管理ツールの起動コマンドを覚えておく。

####  At what time every day is the GoogleUpdateTaskMachineUA task configured to run?

- Task Schedulerの中で確認をしていく

#### What is the name of the hidden folder that is shared?

- Shared Foldersの中で確認をしていく

### Task5

#### What is the command to open System Information? (The answer is the name of the .exe file, not the full path)

- 説明文をよく読む

#### What is listed under System Name?

- System Informationをたちあげる。
- 下の検索を使用して、「name」で検索をしてみる。
- 検索と左側のツリーの関係を確認しながら進める。

####  Under Environment Variables, what is the value for ComSpec?

- System Informationをたちあげる。
- 下の検索を使用して、「name」で検索をしてみる。
- 検索と左側のツリーの関係を確認しながら進める。

#### Task6

####  What is the command to open Resource Monitor? (The answer is the name of the .exe file, not the full path)

- 説明をよく読む

### Task7

####  In System Configuration, what is the full command for Internet Protocol Configuration?

要約すると、cmd.exe経由でipconfig.exeを実行できれば正解です。この問題を通して以下の部分をマスターしましょう。

- cmd.exeのフルパスは？
- ipconfig.exeのフルパスは？
- cmd.exeで、後続する指定されたコマンドパス（今回の場合はipconfig.exe）を実行するオプションは？
- ipconfigでは何が出来るのか？

#### For the ipconfig command, how do you show detailed information?

- ipconfigで何が出来るかを覚えましょう。

### Task8

####  What is the command to open the Registry Editor? (The answer is the name of  the .exe file, not the full path)

- 説明をよく読む
