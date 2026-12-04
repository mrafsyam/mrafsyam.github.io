---
layout: post
title: Error from using Android libraries
date: 2014-03-05 09:15:11 UTC
updated: 2014-03-05 09:15:11 UTC
comments: false
categories:
---

The logcat states something in the line

`Jar Mismatch Found 2 versions of android-support-v4.jar in the dependency list`

It means we have two jar files, one from the project and the other one from the included library.
Delete the one in the current project folder (/libs). As long as the library stays included, this should be fine.

credit : [StackOveflow](http://stackoverflow.com/questions/12045568/jar-mismatch-found-2-versions-of-android-support-v4-jar-in-the-dependency-list)
