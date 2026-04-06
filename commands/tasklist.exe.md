# windowsのタスク一覧

## Message

`/V` で、詳細が見れる

## Command

```bash batch
tasklist.exe
```

## Result

```bash stdout

�C���[�W��                     PID �Z�b�V������     �Z�b�V����# �������g�p��
========================= ======== ================ =========== ============
System Idle Process              0 Services                   0          8 K
System                           4 Services                   0      7,408 K
Secure System                  212 Services                   0    199,936 K
Registry                       252 Services                   0     55,716 K
smss.exe                       860 Services                   0      1,592 K
csrss.exe                     1392 Services                   0      7,208 K
wininit.exe                   1496 Services                   0      9,592 K
services.exe                  1612 Services                   0     20,448 K
LsaIso.exe                    1652 Services                   0      4,748 K
lsass.exe                     1660 Services                   0     36,936 K
svchost.exe                   1796 Services                   0     47,088 K
fontdrvhost.exe               1816 Services                   0      4,764 K
WUDFHost.exe                  1924 Services                   0     32,020 K
WUDFHost.exe                  1728 Services                   0     25,436 K
WUDFHost.exe                  3936 Services                   0     12,300 K
EPDService.exe                3980 Services                   0      8,808 K
Memory Compression            3280 Services                   0     73,088 K
spoolsv.exe                   5140 Services                   0     18,928 K
FusionAPI.exe                 5584 Services                   0     11,928 K

・・・(省略)・・・

tasklist.exe                 27828 Console                    2     11,640 K
conhost.exe                  20808 Console                    2      7,548 K

```

## Tag

win,task,タスク
