# ExploitDBにあるもので、キーワードを絞って検索

## Message

`--definitions`: 定義ファイルの指定（パスを移動させているので、毎回必要）
`-i`: インパクト名を使用して絞込み
  - Elevation of Privilege 
  - Remote Code Execution
  - Denial of Service
  - Information Disclosure
  - Spoofing
  - Tampering
  - No more updates
`-e`: exploit-dbにあるものだけを表示

## Command

```bash batch
wes.py ./win-sysinfo.txt --definitions /opt/wesng/definitions.zip -i Privilege -e
```

## Result

```bash stdout
Windows Exploit Suggester 1.06 ( https://github.com/bitsadmin/wesng/ )
[+] Parsing systeminfo output
[+] Operating System
    - Name: Windows Server 2008 for 32-bit Systems
    - Generation: 2008
    - Build: 6001
    - Version: None
    - Architecture: 32-bit
    - Installed hotfixes: None
[+] Loading definitions
    - Creation date of definitions: 20260828
[+] Determining missing patches
[+] Filtering duplicate vulnerabilities
[+] Applying display filters
[!] Found vulnerabilities!

Date: 20101214
CVE: CVE-2010-3961
KB: KB2442962
Title: Vulnerability in Consent User Interface Could Allow Elevation of Privilege
Affected product: Windows Server 2008 for 32-bit Systems
Affected component: 
Severity: Important
Impact: Elevation of Privilege
Exploit: n/a

・・・(省略)・・・

[-] Missing patches: 16
    - KB2555917: patches 15 vulnerabilities
    - KB2507938: patches 5 vulnerabilities
    - KB952004: patches 4 vulnerabilities
    - KB956572: patches 4 vulnerabilities
    - KB981550: patches 2 vulnerabilities
    - KB978886: patches 2 vulnerabilities
    - KB2393802: patches 2 vulnerabilities
    - KB982799: patches 2 vulnerabilities
    - KB2442962: patches 1 vulnerability
    - KB2518295: patches 1 vulnerability
    - KB2503665: patches 1 vulnerability
    - KB970238: patches 1 vulnerability
    - KB959426: patches 1 vulnerability
    - KB971657: patches 1 vulnerability
    - KB2620712: patches 1 vulnerability
    - KB2305420: patches 1 vulnerability
[I] KB with the most recent release date
    - ID: KB2620712
    - Release date: 20111213
[+] Done. Displaying 44 of the 208 vulnerabilities found.

```

## Tag

win,suggester,脆弱性
