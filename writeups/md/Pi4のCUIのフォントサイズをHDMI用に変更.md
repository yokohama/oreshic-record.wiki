# Pi4のCUIのフォントサイズをHDMI用に変更

**Date:** 2023-02-03 11:59:51

HDMIモニターに接続しているため、めっちゃ文字が小さい。ターミナルアプリではなく、CUIのフォントサイズを大きくしたい。

/boot/config.txtを開く

コメントアウトされている以下の 2 つのコメントを外す。

```
（修正前）
#hdmi_group=1
#hdmi_mode=4

（修正後）
hdmi_group=1
hdmi_mode=4
```

再起動して反映

```
$ reboot
```
