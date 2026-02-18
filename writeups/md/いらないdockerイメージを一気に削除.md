# いらないdockerイメージを一気に削除

**Date:** 2023-02-08 15:29:27

一覧表示して、\<none\>のところだけ一気に消したい。

```
$ docker images
REPOSITORY                                                    TAG       IMAGE ID       CREATED        SIZE
2-1-server                                                    latest    453cab11782c   3 weeks ago    816MB
<none>                                                        <none>    0e480038c991   3 weeks ago    720MB
1-1-api                                                       latest    3f0bb4db2a11   3 weeks ago    907MB
<none>                                                        <none>    0b7c2a40bca3   3 weeks ago    907MB
0-1                                                           latest    f6806cc956f5   7 weeks ago    797MB
```

結論

```
$ docker images | grep none | awk '{print $3}' | xargs docker rmi
```
