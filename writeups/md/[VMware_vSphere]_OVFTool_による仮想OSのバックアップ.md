# \[VMware vSphere\] OVFTool による仮想OSのバックアップ

**Date:** 2024-03-20 09:47:14

### インストール

<https://customerconnect.vmware.com/en/downloads/info/slug/datacenter_cloud_infrastructure/vmware_vsphere/7_0#drivers_tools>

上記のURLにアクセス

![](./img/s3/2024/03/範囲を選択_085-1024x393.jpg) ![](./img/s3/2024/03/範囲を選択_086-1024x376.jpg)

OSを選択してダウンロード。

### 仮想OSのエクスポート

```
$ ovftool --noSSLVerify --X:logFile=ovftool.log --X:logLevel=verbose vi://<Esxiのユーザー名>:<Esxiパスワード>@<EsxiのIP>/<仮想マシーン名> <ローカルの保存先>
```

##### 注意点）

- エクスポートするには、仮想マシーンを停止しておく必要があります。
- パスワードに `#` や `!` などの特殊文字が含まれている場合は、`\#` や `\!` のようにエスケープが必要です。
- 仮想マシーン名が、例えば、`[Vuln] Ubuntu` のような特殊文字や空白が含まれている場合も、`\[Vuln\]\ Ubuntu` のようにエスケープが必要です。

うまく行くと以下のように進捗が表示されるので待ちます。

```
Opening VI source: vi://<Esxiユーザー名>@<EsxiのIP>/<仮想マシーン名>
Opening OVF target: /tmp
Writing OVF package: /tmp/[Ops] Kali/[Ops] Kali.ovf
Disk progress: 14%
```

無事に完了すると以下のようになります。

```
Opening VI source: vi://root@192.168.1.98:443/[Ops]%20Kali
Opening OVF target: /tmp
Writing OVF package: /tmp/[Ops] Kali/[Ops] Kali.ovf
Transfer Completed                    
Completed successfully
```

保存先に指定したフォルダには以下のファイルが作成されています。

```
ls -l \[Ops\]\ Kali
合計 32233372
-rw-r--r-- 1 banister banister 33006931968  3月 20 08:56 '[Ops]_Kali-disk1.vmdk'
-rw-r--r-- 1 banister banister        8684  3月 20 08:56 '[Ops]_Kali-file1.nvram'
-rw-r--r-- 1 banister banister         282  3月 20 08:56 '[Ops] Kali.mf'
-rw-r--r-- 1 banister banister       11429  3月 20 08:56 '[Ops] Kali.ovf'
```
