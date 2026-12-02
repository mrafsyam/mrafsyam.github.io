---
layout: post
title: Stop relogin everytime pushing to github repo
date: 2020-04-08 13:29:35 UTC
updated: 2020-04-08 13:29:35 UTC
comments: false
categories:
---

Instead, lets permanently authenticating with Git repositories using username and password.
Run following command to enable credential caching:

> \$ git config credential.helper store

Afterwards, make some changes, commit and try with git push.

No more relogin.
