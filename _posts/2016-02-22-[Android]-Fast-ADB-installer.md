---
layout: post
title: Android Fast ADB installer
date: 2016-02-22 06:45:06 UTC
updated: 2016-02-22 06:45:06 UTC
comments: false
categories:
---

![](https://2.bp.blogspot.com/-DBSsq5Z5A1g/Vsqt9LzjCcI/AAAAAAAABT8/b0wHBuVdWjI/s400/how-to-install-adb-driver.png)

If you need just the adb tool for debugging your mobile app, but you don't need the whole big size SDK, use this tool : Download **[15 seconds ADB Installer v1.3](https://drive.google.com/file/d/0B95Qjfn3s5vkaEdGMUZxLTlrT2c/view?usp=sharing)Features:**
Small - 9.18 MB
Fast - 15 seconds install
Include - ADB, Fastboot and also Drivers
Easy to install - just run it and program will guide you
Clean - ADB and Google Drivers from latest SDK

**Install process:**
1. Run it with administrator privileges
2. Press Y/Yes to install ADB and Fastboot or N/No to skip
3. Press Y/Yes to install ADB system-wide or N/No for current user only
4. Press Y/Yes to install Drivers or N/No to skip
5. Continue Driver installation
6. 15 seconds passed - finished!

**Notes:**
System-wide: ADB and Fastboot are installed to %SystemDrive%\adb directory, and added system-wide path.
Current user only: ADB and Fastboot are installed to %UserProfile%\adb directory, and added path for current user.
CMD can use ADB and Fastboot from any directory.
Drivers are installed to system - no need to install them from directories.
Installer automaticly decides if install 32-bit or 64-bit drivers.
If you have problem with driver enumeration in Windows 8.1 install update KB2917929
