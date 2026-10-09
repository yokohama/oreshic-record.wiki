# ローカルDBアクセス 

ローカル環境に開発・実験目的でDBをdockerで用意してある。

# 起動
```bash
docker start mysql-db 
docker start postgres-db
```

# アクセス
```bash
mysql -h 127.0.0.1 -P 3306 -u root -p #パスワード: root
psql  -h 127.0.0.1 -p 5432 -U root #パスワード: root
```

# postgersコマンドメモ

- データベース一覧
```sql
root=# \l
```

- use データベース
```sql
root=# \c sandbox
```

- テーブル一覧
```sql
sandbox=# \dt
```

## Tag
開発, dev, mysql, psql, docker, ローカル, local, sandbox
