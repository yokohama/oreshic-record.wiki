# neovimでのC++のエラー

**Date:** 2024-01-04 10:40:10

#### 症状

`'iostream' file not found` のエラーが出ており、それに関連する箇所もエラーが出ている。

![](./img/s3/2024/01/範囲を選択_040.jpg)

#### 解決策

.zshrcに、CPLUS_INCLUDE_PATHを指定を追加してあげる。

```
# C++
export CPLUS_INCLUDE_PATH=/usr/include/c++/11:/usr/include/x86_64-linux-gnu/c++/11
```
