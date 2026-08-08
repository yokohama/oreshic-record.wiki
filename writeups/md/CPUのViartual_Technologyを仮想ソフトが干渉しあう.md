# CPUのViartual Technologyを仮想ソフトが干渉しあう

**Date:** 2025-02-10 15:04:04

WSL2と、VM Wareを同時に使うことが多いのですが、VMwareのCPU設定をVT-xをONにすると、WSL2で使用している仮想環境とバッティングしてエラーが出ます。

![](./images/2025_02_2f50d6ba.png)

現時点で私の環境では、WSL2とVMware同時にVT-xを使用する方法が見つからなかったため、めっちゃ面倒ですが、以下の様に使い分けするためのメモです。。。wlsでubuntuやめて、どうせならvmwareに引っ越ししようかな。こんなことばっかりやっている気がする涙

- WSL2を使いたい場合。VMwareでVT-xを使用しない場合は共存可能。
  - 「仮想マシンプラットフォーム」をONにしてOSの再起動。
  - 「windowsセキュリティ」＞「デバイスセキュリティ」＞「コア分離」＞メモリ整合性＝＞ON
- VMwareで、VT-xを使用したい場合。WSL2は使えない。
  - 「仮想マシンプラットフォーム」をOFFにしてOSの再起動。
  - 「windowsセキュリティ」＞「デバイスセキュリティ」＞「コア分離」＞メモリ整合性＝＞ON

![](./images/2025_02_1a2e49db.png) ![](./images/2025_02_6e3b1826.png)

## Tag
CPU,cpu,viartual,technology
