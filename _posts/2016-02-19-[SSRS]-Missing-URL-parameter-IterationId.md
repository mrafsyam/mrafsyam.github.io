---
layout: post
title: SSRS Missing URL parameter - IterationId
date: 2016-02-19 07:06:31 UTC
updated: 2016-02-19 07:06:31 UTC
comments: false
categories:
---

Your SSRS report previewed well on Visual Studio but when publishing it, you were prompted with the following error:

```
Error caught in Application_Error event:

Microsoft.Reporting.WebForms.HttpHandlerInputException: Missing URL parameter: IterationId
```

To go around this, add your site to "Compatibility View Setting" of your Internet Explorer and voila!

![](https://4.bp.blogspot.com/-hhhaDgzY6ag/VsaIaT4ud8I/AAAAAAAABTk/_P_4k9nlafo/s320/1.png)

![](https://1.bp.blogspot.com/-y_KWUmdeelk/VsaIoEP-NSI/AAAAAAAABTo/ewUiZNzZZ_w/s320/2.png)
