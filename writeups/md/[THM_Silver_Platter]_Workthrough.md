# \[THM: Silver Platter\] Workthrough

**Date:** 2025-02-16 20:23:12

[Silver Platter](https://tryhackme.com/room/silverplatter) のCTFのウォークスルー

### 調査

![](./images/2025_02_d5bea03c.png)

22と80と8080が空いているので検証してみる。

#### 80番

![](./images/2025_02_23574572.png)

特に気になる点がなく、「#/contact」ページの、キーワードが２つ。「Silverpeas」と「scr1ptkiddy」。ヒントになるかも。

ディレクトリ検索は特に収穫無し。

![](./images/2025_02_a59b0b95.png)

#### 8080番

![](./images/2025_02_690f8e32.png)

ひどい、、（笑）ディレクトリ検索もしてみる。

![](./images/2025_02_25a81e83.png)

少し興味深いものを発見。「console」と「website」。それぞれアクセスしてみるも、「404」と「Forbidden」。さらにそれぞれのディレクトリを深掘ってみるものの収穫無し。ベクターがが違うのかも。

#### 22番

先ほどの「scr1ptkiddy」が気になるが、CTFの説明にブルートフォースは無駄的なことが書いてあるので、一旦スキップ。

最初に見つけた、「If you'd like to get in touch with us, please reach out to our project manager on Silverpeas. His username is "scr1ptkiddy".」にヒントがあるか？「Silverpeas」でググってみる。そう振ると、[コラボレーションツールとして存在している](https://www.silverpeas.com/en/)みたい。知らなかった。しかし、ログイン画面などは先ほどの調査では見つかっていない。「Silverpeas」「default」「login」「url」で検索すると、以下の情報が見つかった。そして初期のクレデンシャルは、「SilverAdmin」「SilverAdmin」だ。

![](./images/2025_02_ec1fd5d6.png)

「http://\<IPアドレス\>:8080/silverpeas/defaultLogin.jsp」でログイン画面が見つかった。

![](./images/2025_02_d876f26c.png)

初期クレデンシャルでログインを試みるが、当然無理。ソースなども見てみるが、特にバージョンを特定できるような情報はなし。

### イニシャルアクセス

「silverpeas」「cve」で検索すると、いきなりいいのが見つかった。

<https://github.com/advisories/GHSA-4w54-wwc9-x62c>

上記報告に従って、リクエストボディから「&Password=SilverAdmin」を消して送信してみる。

![](./images/2025_02_1c22adad.png)

そうすると、Responseのロケーションには、転送先のURLが渡されていることが確認できる。このURLにアクセスをしてみる。

![](./images/2025_02_2bb14d39.png)

何と簡単には入れてしまった。しかし何語かわからないのと、UIがわかりずら過ぎるのと重いので何をしていいのやら迷う。ひたすらポチポチする。そうするとメンバー一覧の画面を見つける。とにかくつまらなそうなアプリだ。

![](./images/2025_02_b7558709.png)

同関連しているのかはわからないが、最初に見つけた「scr1ptkiddy」がいる。また「Administrateur」と「Manager」がいる。何語？

先ほどのCVEが他のユーザーにも通用するのかを試してみよう。ログアウトしたいが、それすらどこにあるかわからないので、Cookieを消す。

Managerでリクエストを送信したところ、こちらもLocationが返ってきたようだ。

![](./images/2025_02_787b78fc.png)

入れた汗

![](./images/2025_02_52d82e33.png)

なぜこんなことになってしまっているだろうか、このアプリは、、、、

先ほどと違い目を引くのが、「１件の通知」。この中を見ると、sshのクレデンシャル情報が見つかった。

![](./images/2025_02_78fe1cc6.png)

はいれた。「user.txt」を発見して１つ目のフラグゲット。

### 権限昇格

さて何やっていこう？まずは、「linpeas」と「GTFOBins」あたりか。実はさっきの管理画面をポチポチしている際に、別のPCも発見したんだけどそれは一旦スキップ。

`ls /home` と、`cat /etc/passwd` で、「tim」と「tyler」を発見。続けて、linpeasを実行。

![](./images/2025_02_4c07c3e1.png)

特に何も見つからず。実は、「pkexec」のcveが見つかってそこに結構な時間を割いたんだけど、パッチが充てられていて成果はなかった。

```
$ cat /var/log/auth.* | grep -ai pass
```

これにより、tylerさんが、dockerを起動している際に、環境変数に `POSTGRES_PASSWORD` を渡している。パスワードが判明。しかし、なぜこれlinpeasで検出されなかった？？？

見つかったのは、postgresのパスワードだけど、これでtylerにsu出来るか試す。

![](./images/2025_02_8e71684b.png)

できた。そんで、tylerさんが出来ることの確認。

![](./images/2025_02_beb90d89.png)

当然ですが、フルですね！では、遠慮なく


![](./images/2025_02_7c874d01.png)

rootになれたので、/root/root.txtを開いて、２つ目のフラグゲット。これにて完了。
