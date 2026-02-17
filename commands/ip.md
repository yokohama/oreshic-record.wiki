# ルーティングの確認

## Message

{none}

## Command

```bash batch
ip route show
```

## Result

```bash stdout
default via 172.21.16.1 dev eth0 proto kernel 
172.17.0.0/16 dev docker0 proto kernel scope link src 172.17.0.1 linkdown 
172.18.0.0/16 dev br-c26e5aafb08f proto kernel scope link src 172.18.0.1 linkdown 
172.21.16.0/20 dev eth0 proto kernel scope link src 172.21.31.88 

```

## Tag

{none}
