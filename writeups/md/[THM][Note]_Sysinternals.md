# \[THM\]\[Note\] Sysinternals

**Date:** 2023-07-03 12:22:00

<https://tryhackme.com/room/btsysinternalssg>

このルームで覚えておきたいこと。

- **cms + rでコマンドを起動させる際に、「-accepteula」を付けると一々画面で「Agree」を選択せずに実行できる。**コレを覚えると初動が早い。

### Task4

#### There is a txt file on the desktop named file.txt. Using one of the three discussed tools in this task, what is the text within the ADS?

##### 考え方）

- ファイルに付属しているデータストリームの見方を理解する。
- 付属しているデータストリームの中身の見方を理解する。

以下のコマンドでファイルにくっついている複数のADSを確認。今回は1つしか付いていなかった。

![](./img/s3/2023/07/範囲を選択_287.png)

以下のコマンドでくっついているデータの中身を確認。

![](./img/s3/2023/07/範囲を選択_288.png)

### Task5

#### Using WHOIS tools, what is the ISP/Organization for the remote address in the screenshots above?

##### 考え方）

- 問題が結構意味不明。
- 仮想環境でTCPViewを操作してEstablishedのサービスをwhoisすると思いきや、だた問題に乗っているキャプチャー（以下のもの）のIP「52.154.170.73」をwhoisするだけの問題。

![](./img/s3/2023/07/範囲を選択_289.png)

- iplookupで検索

![](./img/s3/2023/07/範囲を選択_290.png)

### Task6

#### Autoruns \[ Image Hijacks \]

- 
- 
- 名前から想像できるような悪いものではない。
- ユーザーが指定したプログラムとは異なるプログラムを実行するASEPが存在する事を意味している。＝＞簡単にいうとリダイレクト。
- ASEP（オートスタート・エクステンシビリティ・ポイント）。Windows内に200位上ある自動開始の拡張ポイント。

##### 例えばどんなのがある？

- 以下は、taskmgr.exe（タスクマネージャー）を起動しているが、その代わりに実際はプロセスエクスプローラーが起動されている例。コマンドがリダイレクトされている。

![](./img/s3/2023/07/範囲を選択_292.png)

- 以下は、全ての.htmlや.htmファイルの実行の関連付けをインターネットエクスプローラーに紐づけている。

![](./img/s3/2023/07/範囲を選択_294.png)
