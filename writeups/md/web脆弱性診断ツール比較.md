# web脆弱性診断ツール比較

**Date:** 2023-04-02 13:36:40

今後の追加・修正していく。

<table>
<colgroup>
<col style="width: 20%" />
<col style="width: 20%" />
<col style="width: 20%" />
<col style="width: 20%" />
<col style="width: 20%" />
</colgroup>
<thead>
<tr class="header">
<th>ツール</th>
<th>自動総テスト</th>
<th>手動テスト</th>
<th>プロキシ機能</th>
<th>レポート</th>
</tr>
</thead>
<tbody>
<tr class="odd">
<td>Nikto</td>
<td>はい</td>
<td>いいえ</td>
<td>いいえ</td>
<td>-Format htmlとかで代用</td>
</tr>
<tr class="even">
<td>Burp Suite Community</td>
<td>いいえ<br />
<br />
一度Proxyでinterseptした内容を、Intruderに送り可能。だが自動とは言えない。</td>
<td>かなり細かくできる</td>
<td>はい</td>
<td>いいえ</td>
</tr>
<tr class="odd">
<td>Burp Suite Professional</td>
<td>はい</td>
<td>かなり細かくできる</td>
<td>はい</td>
<td>はい（PDF, HTML, XML）</td>
</tr>
<tr class="even">
<td>Gobuster</td>
<td>いいえ</td>
<td>いいえ</td>
<td>いいえ</td>
<td>ディレクトリの発見に特化している。xssなどの脆弱性はできない。</td>
</tr>
<tr class="odd">
<td>OWASP ZAP</td>
<td>はい</td>
<td>はい</td>
<td>はい</td>
<td>はい（XML, HTML, JSON, MD）日本語文字化け</td>
</tr>
</tbody>
</table>
