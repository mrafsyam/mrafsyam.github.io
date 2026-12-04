---
layout: post
title: Oracle INS-30131 Initial setup error
date: 2016-06-14 20:14:18 UTC
updated: 2016-06-14 20:14:18 UTC
comments: false
categories:
---

Had trouble with it. Found some fixes

Fix 1 :

- Enable administrative share for C\$ (Please check with your System Admin to do this or See Microsoft document http://support.microsoft.com/kb/314984)
- Check that it is ok:
- net use \\c\$ should work
- the current user (i.e. user in administrator group) should have all privileges on the default share
- Retry the installation
- Remove the administrative share again

Fix 2 :

- Remove the OracleRemExecService before doing the Oracle Client 12c Release 1 32-bit or 64-bit installation on the same Microsoft Windows x64 (64-bit) after installing the Oracle 64-bit or 32-bit software .
- Go to the Windows 'Services'
- Stop OracleRemExecServiceV2
- ( This service is having a intelligence .Once someone tries to stop it this service gets deleted. This is due to the fact ,that this service is not running from the Oracle Home like other oracle services ,but from temp . For example : C:\Users\AppData\Local\Temp\oraremservi... )
- Then try to install the Oracle 12c 32-bit or 64-bit on the same Microsoft Windows x64 (64-bit)

Fix 3 :

- Launch cmd.exe in Administrator mode
- SET TEMP = C:\TEMP
- Run the installer from that command window
