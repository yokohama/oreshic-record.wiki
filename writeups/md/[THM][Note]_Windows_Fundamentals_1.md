# \[THM\]\[Note\] Windows Fundamentals 1

**Date:** 2023-11-23 16:04:59

[https://tryhackme.com/room/windowseventlogs](https://tryhackme.com/room/windowsfundamentals1xbx)

### Task1

- Attack Machineを起動する
- kaliをvpnにつなぐ
- `xfreerdp /v:<MACHINE_IP> /u:administrator /p:letmein123!`を実行して、RDPに接続

### Task2

- 以下の記事をよく読む。

<https://www.microsoft.com/en-us/windows/compare-windows-11-home-vs-pro-versions>

### Task3

- ここではWindows GUIの構成になれます。
- 答えを気にせずに、色々と触ってみましょう。

### Task4

####  What is the meaning of NTFS?

- 説明をよく読む。また、NTFSとFATは基本的なファイルシステムなので、仕様なども覚えておくといいです。

### Task5

#### What is the system variable for the Windows folder?

- 説明をよく読む。

##### Lab

- Terminalを開いて、以下のコマンドを実行してみよう。

```
echo %path%
echo %username%
echo %userprofile%
echo %windir%
```

### Task6

- 説明に従って実際に触ってみましょう。

### Task7

- 説明に従って実際に触って見ましょう。
- UACはwindowsの権限周りで非常に重要です。[こちら](https://learn.microsoft.com/en-us/windows/security/application-security/application-control/user-account-control/how-it-works)に詳しく説明があります。

### Task8

- 説明に従って実際に触ってみましょう。
- コントロールパネルは設定メニューと並びwindowsではよく使います。メニュー項目に慣れて置きましょう。

### Task9

####  What is the keyboard shortcut to open Task Manager?

- 本文中には答えの説明はありません。
- [こちら](http://What%20is%20the%20keyboard%20shortcut%20to%20open%20Task%20Manager?)の記事をよく読み答えを探しましょう。
