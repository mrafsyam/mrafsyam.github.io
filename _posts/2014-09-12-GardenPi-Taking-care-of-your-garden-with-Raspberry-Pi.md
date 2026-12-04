---
layout: post
title: GardenPi Taking care of your garden with Raspberry Pi
date: 2014-09-12 18:55:14 UTC
updated: 2014-09-12 18:55:14 UTC
comments: false
categories:
---

I want to start collecting Raspberry Pi's based projects so that when time comes (and as they becomes financially do-able), I'll be able to build a couple of these useful ones. You know, never stop learning, never stop innovating.

This one is not like any micro-controller based garden watering systems. It uses weather forecast (forecast.io API) to determine whether or not the watering should be done for the day! Sounds good, right?

I don't want these to be lost when the articles got deleted or the website becomes unavailable. So, I'd a copy of the articles here and put the reference where it's due.

Project Name : GardenPI
Project Reference : **[LINK](http://spin.atomicobject.com/2014/06/28/raspberry-pi-gardening/)**

--------

Like any good “lazy programmer,” I’m always looking for ways to automate. This spring’s project: monitoring and watering my garden. I had a wifi-enabled Raspberry Pi laying around and decided to put it to good use. For this project I wanted to do better than just a glorified timer. The goal: An automated watering system that can use the weather forecast, soil, light, and temperature sensors to keep my garden looking great all summer.

**Phase 1 : Timer and Forecast-based Watering**

I’ve written a simple script that wakes up at 10PM, determines the likelihood of rain, and waters accordingly. The script looks up the forecast using the [Forecast.io API](https://developer.forecast.io/). If there is less than a 50% chance of rain, the GardenPi will water for a short duration.

Future phases (already underway) will include sensors for temperature, soil moisture, light, and humidity. Based on that information, the GardenPi will be able to make better watering decisions. The sensor data could be made available via an onboard website or mobile application. Better sensors, form factor, time lapse, and user interface are all things that I’ll be looking at for future versions.

I’ve learned a lot in the last few weeks from building this project — a little bit more about basic electronics, how to solder, how to draw up schematics, and the joy of building actual gizmos that serve a purpose. I’ve also learned that I’m not the only one doing this kind of project with the Raspberry Pi; I’ve included links to other projects at the end of this post.

**Required Parts (approx. cost ~\$85)**

- Raspberry Pi
- USB Wifi Dongle
- SD Card
- Soaker / Drip hose throughout the garden
- [Solenoid](https://www.sparkfun.com/products/10456) for turning on the soaker hose
- A female hose swivel adapter to connect your garden hose to the solenoid
- [Relay](http://www.digikey.com/product-detail/en/LCA701/CLA386-ND/3077642) for switching 12V power
- 12V / Raspberry Pi power supplies
- Assorted electronics (breadboard, resistors, wires, LED)
- High tech weather resistant case (aka medium sized Tupperware container)

**Schematics**

![](http://1.bp.blogspot.com/-_zLPIIoDppk/VBNAcIIF_WI/AAAAAAAABAY/A_-ahqLC9pg/s1600/basic_watering_schematic.png)

**Getting Rpi ready**

1.  Install [Raspbian](http://www.raspbian.org/) and configure WiFi access.
2.  Install Ruby for root user.
3.  Run `gem install god`.
4.  Pull the [garden_pi_waterer repository](https://github.com/shawn42/garden_pi_waterer) && bundle install to install dependencies.
5.  Modify the parameters (forecast.io API key, timing info, etc.) in `environment.rb`.
6.  Build out breakout board (see schematic below).
7.  Connect the solenoid between water source and soaker hose, taking note of the directional arrow on the solenoid and using the adapter to connect the male end of your garden hose to the input on the solenoid.
8.  Power up the Pi and your 12V power supply.
9.  Install `install/init.d` to `/etc/init.d/god` and follow instructions in that file
10. Install `god.conf` to `/home/pi`
11. Restart and enjoy.

**Results**

I’ve watered my garden with a Raspberry Pi. Success. There is a lot of room for improvement, and I’m looking forward to extending the GardenPi’s capabilities.
