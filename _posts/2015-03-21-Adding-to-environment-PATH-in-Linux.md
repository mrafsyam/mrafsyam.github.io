---
layout: post
title: Adding to environment PATH in Linux
date: 2015-03-21 08:27:22 UTC
updated: 2015-03-21 08:27:22 UTC
comments: false
categories:
---

To add any application binaries to PATH, modify the application folder path.

```
 export PATH=$PATH:/opt/apps
 export PATH=$PATH:/home/bin
 export PATH=$PATH:/home/raf/Android/Sdk/platform-tools
```

To see what's in PATH, use
`echo $PATH`
