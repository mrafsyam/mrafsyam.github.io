---
layout: post
title: "Git How to stop relogin on every push"
date: 2020-04-08 00:00:00 UTC
comments: true
categories:
---

Lets permanently authenticating with Git repositories using username and password.

Run following command to enable credential caching:

```
$ git config credential.helper store
```

Afterwards, make some changes, commit and try with git push.

No more relogin.
