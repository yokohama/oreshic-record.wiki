# \[THM\]\[Note\] Phishing Analysis Tools

**Date:** 2023-08-09 14:44:09

<https://tryhackme.com/room/phishingemails3tryoe>

### Task3

####  What is the official site name of the bank that capitai-one.com tried to resemble?

##### 考え方）

- 対象となる「capitai-one」をグーグルで検索してみる。
- 本物のサイトが出てくる。

![](./img/s3/2023/08/範囲を選択_053.bmp)

### Task7

####  What brand was this email tailored to impersonate?

##### 考え方）

- 「Phish3Case1-.eml」が対象のファイル。
- このファイルをThunderBirdで開く。

![](./img/s3/2023/08/範囲を選択_054.bmp)

#### What is the originating IP? Defang the IP address. 

##### 考え方）

- ヘッダーをよく確認する。

![](./img/s3/2023/08/範囲を選択_055.bmp)

#### From what you can gather, what do you think will be a domain of interest? Defang the domain.

##### 考え方）

- 相手のドメインはなにか？と聞いているので、ヘッダーをよく見る。

![](./img/s3/2023/08/範囲を選択_056.bmp)

#### What is the shortened URL? Defang the URL.

##### 考え方）

- リンクになっている箇所を右クリック。
- くれぐれもクリックしてリンク先を開かないように注意。

![](./img/s3/2023/08/範囲を選択_057.bmp)

- デファング記法とのことなので、CyberChefを使用すると便利。
- 「Operations」のしたの「Serch」に、「url」と入れる。
- 「Defang URL」のメニューが出てくるのでダブルクリック
- 「Input」に対象のURLを入力。
- 「Output」にデファングされたURLが表示される。

![](./img/s3/2023/08/範囲を選択_058.bmp)

### Task8

####  What does AnyRun classify this email as?

##### 考え方）

- AnyRunになれるつもりで画面操作を試してみる。

![](./img/s3/2023/08/範囲を選択_059.bmp) 

![](./img/s3/2023/08/範囲を選択_060.bmp)

####  What is the SHA 256 hash for the PDF file?

##### 考え方）

![](./img/s3/2023/08/範囲を選択_061.bmp)

####  What two IP addresses are classified as malicious? Defang the IP addresses. (answer: **IP_ADDR,IP_ADDR**)

##### 考え方）


![](./img/s3/2023/08/範囲を選択_062.bmp) 



![](./img/s3/2023/08/範囲を選択_063.bmp)


####  What Windows process was flagged as **Potentially Bad Traffic**?

##### 考え方）

![](./img/s3/2023/08/範囲を選択_064.bmp)

### Task9

####  What domains are listed as malicious? Defang the URLs & submit answers in alphabetical order. (answer: **URL1,URL2,URL3**)

##### 考え方）

![](./img/s3/2023/08/範囲を選択_065.bmp)

####  What vulnerability does this malicious attachment attempt to exploit?

##### 考え方）

- 「What vulnerability」が、「CVE」だと翻訳できるとわかりやすい。

![](./img/s3/2023/08/範囲を選択_066.bmp)
