---
layout: post
title: SSRS Clear Report Data Cache easily
date: 2016-02-05 08:17:47 UTC
updated: 2016-02-05 08:17:47 UTC
comments: false
categories:
---

Some changes on your SSRS report weren't being reflected when you run it, especially when you made changes on the SP.

Why? SSRS kept a data cache file of the report when you first ran it. By running the report again, *sometimes* SSRS only retrieves the data cache file instead of actually running the report entirely again. I think this is only the case when you made changes structurally (getting new data column, maybe?) on your SP.

Let's create a shortcut to remove these files :

Go to Tools \> External Tools

Add a new tool with the following settings:

Title: Clear Report Data Cache
Command: "%WinDir%\System32\cmd.exe" Arguments: /C DEL /S /Q "\$(SolutionDir)\\.rdl.data"
Check options: Use Output window & Close on exit

![](https://3.bp.blogspot.com/-8Epwtmr6Uhw/VrQhUGOhMJI/AAAAAAAABS8/7If5PR8snVo/s400/111.png)

Now you can run it. Just to Tools \> Clear Report Data Cache

![](https://1.bp.blogspot.com/-dS-pV9yjgIw/VrQh0HSWEII/AAAAAAAABTE/jcmZMhRd5kE/s400/111.png)

You can check the output window

![](https://2.bp.blogspot.com/--57qX2lqLv4/VrQiHaaWxJI/AAAAAAAABTQ/ueuH9HHWI30/s640/111.png)

Credit [**Jason Faulkner**](http://jasonfaulkner.com/)
