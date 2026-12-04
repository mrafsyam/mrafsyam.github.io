---
layout: post
title: The APR based Apache Tomcat Native library was not found on the java.library.path
date: 2017-08-31 06:01:01 UTC
updated: 2017-08-31 06:01:01 UTC
comments: false
categories: java tomcat
---

Getting this message when running JasperServer :

`The APR based Apache Tomcat Native library which allows optimal performance in production environments was not found on the java.library.path`

...and SO says :

From [Apache Portable Runtime (APR) based Native library for Tomcat](http://tomcat.apache.org/tomcat-6.0-doc/apr.html):

> Tomcat can use the Apache Portable Runtime to provide superior scalability, performance, and better integration with native server technologies. The Apache Portable Runtime is a highly portable library that is at the heart of Apache HTTP Server 2.x. APR has many uses, including access to advanced IO functionality (such as sendfile, epoll and OpenSSL), OS level functionality (random number generation, system status, etc), and native process handling (shared memory, NT pipes and Unix sockets).

The library is bundled into an OS specific dll (tcnative-1.dll) loaded via Java Native Interface (JNI). It allows tomcat to use OS functionalities not provided in the Java Runtime (such as sendfile, epoll, OpenSSL, system status, etc.). Tomcat will run just fine without it, but for some use cases, it will be faster with the native libraries.

If you really want it, download the [`tcnative-1.dll` (or `libtcnative.so` for Linux)](http://tomcat.apache.org/tomcat-8.5-doc/apr.html#Installation) and put it in the bin folder, and add a system property to the launch configuration of the tomcat server in eclipse.

```
 -Djava.library.path=c:\dev\tomcat\bin
```
