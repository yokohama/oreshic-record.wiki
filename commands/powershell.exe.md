# Windows CPU使用量トップ15

## Message

WorkingSet64: プロセスが現在物理メモリ(RAM)上に保持しているメモリ量(バイト単位、64bit値)

具体的には：
- 実際にRAMに読み込まれているページの合計サイズ
- ディスクにスワップアウトされた分は含まない
- 他プロセスと共有しているDLL等のメモリも含む

## Command

```bash batch
powershell.exe Get-Process | Sort-Object -Property CPU -Descending | Select-Object -First 15 Name, CPU, WorkingSet64, Id | Format-Table -AutoSize
```

## Result

```bash stdout

Name                         CPU WorkingSet64    Id
----                         --- ------------    --
OneDrive                 218.375    414613504 18148
procexp64             212.453125     97603584  5804
explorer              174.921875    504897536 12684
chrome                116.234375    490250240  2316
OneDrive.Sync.Service 110.265625    122159104 12672
ctfmon                     92.75    197816320  4772
chrome                  89.34375    498343936 15492
WindowsTerminal        81.046875    202366976 16960
UnInstDaemon            74.34375     42512384 21500
logioptionsplus_agent  70.515625    194412544 10464
chrome                  65.34375    631894016 11976
chrome                 59.078125     89440256  1240
BingWallpaper           56.84375    210612224 17908
chrome                 55.640625    286867456  2768
chrome                 34.484375    336171008 16692



```

## Tag

win,cpu,パフォーマンス
# Windows メモリ使用量トップ15

## Message

{none}

## Command

```bash batch
powershell.exe Get-Process | Sort-Object -Property WorkingSet64 -Descending | Select-Object -First 15 Name, @{N='MemoryMB';E={[math]::Round($_.WorkingSet64/1MB,0)}}, CPU, Id | Format-Table -AutoSize
```

## Result

```bash stdout

Name     MemoryMB CPU           Id
----     -------- ---           --
vmmemWSL     2491             8540
sqlservr      707             6920
chrome        602 65.40625   11976
explorer      522 177.1875   12684
chrome        481 18.578125  15216
chrome        476 92.15625   15492
chrome        471 121.609375  2316
chrome        424 12.515625  20400
OneDrive      396 225.375    18148
chrome        321 34.640625  16692
chrome        319 27.84375   18460
MsMpEng       318             7084
chrome        294 28.15625   15744
chrome        293 29.734375  19436
chrome        289 23.875     19804



```

## Tag

win,メモリ,パフォーマンス
# Windows システムメモリ概要

## Message

{none}

## Command

```bash batch
powershell.exe Get-CimInstance Win32_OperatingSystem | Select-Object @{N='TotalMemGB';E={[math]::Round($_.TotalVisibleMemorySize/1MB,1)}}, @{N='FreeMemGB';E={[math]::Round($_.FreePhysicalMemory/1MB,1)}}, @{N='UsedPercent';E={[math]::Round((1-($_.FreePhysicalMemory/$_.TotalVisibleMemorySize))*100,0)}}
```

## Result

```bash stdout

TotalMemGB FreeMemGB UsedPercent
---------- --------- -----------
      63.4      42.9          32



```

## Tag

win,メモリ,パフォーマンス
