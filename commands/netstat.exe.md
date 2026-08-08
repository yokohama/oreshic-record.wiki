# winの開放ポート確認

## Message

{none}

## Command

```ps1 batch
netstat.exe -an
```

## Result

```ps1 stdout

�A�N�e�B�u�Ȑڑ�

  �v���g�R��  ���[�J�� �A�h���X      �O���A�h���X           ���
  TCP         0.0.0.0:135            0.0.0.0:0              LISTENING
  TCP         0.0.0.0:445            0.0.0.0:0              LISTENING
・・・（省略）・・・
  UDP         [fe80::f5ca:3bdf:6553:f9ed%18]:49184  *:*                    

```

## Tag

win,net,port,ポート
