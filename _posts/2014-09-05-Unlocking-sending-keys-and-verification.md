---
layout: post
title: Unlocking - sending keys and verification
date: 2014-09-05 11:21:48 UTC
updated: 2014-09-05 11:21:48 UTC
comments: false
categories:
---

In the last meeting, we discussed on how we can implement the verification of the key in the most efficient way, while not risking the security aspect of the system.

We agreed that we would be implementing a distance measuring mechanism (I'll write about it in another post), in which the door is to be set "ready to be unlocked" only when the user is within the safe distance from the door (2-3 meters).

This adds another type of verification which is the *distance between the user and the Rpi* itself.

![](http://4.bp.blogspot.com/-Fow_Fx1vjws/UlZ_phhge2I/AAAAAAAAAyc/2pgSaNEVook/s640/Untitled+drawing+(2).jpg)

The figure above shows how Rpi is used to validates both 'distance' and 'key'. Alternatively, 'distance' can be validated via the Android App itself.
