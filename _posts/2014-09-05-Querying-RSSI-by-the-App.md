---
layout: post
title: Querying RSSI by the App
date: 2014-09-05 11:21:48 UTC
updated: 2014-09-05 11:21:48 UTC
comments: false
categories:
---

I have mentioned before that we have 2 ways to check for signal strength (which then approximates distance) of the bluetooth communication in our system, particularly between the App and the Rpi.

1. Query done by Rpi
2. Query done by Android App

I have not yet checked on how I can get the first step done programmatic-ally, for the purpose of integrating it into our Server program. This example showed how it is done via terminal : [forum link](http://www.raspberrypi.org/phpBB3/viewtopic.php?t=47466&p=372150).

However, I have a written a simple app for the 2nd method. This App catches the RSSI values of every bluetooth devices it found during 'discovery' by *requesting* an extra field in ACTION_FOUND intents of the discovery : EXTRA_RSSI. This value (of data type Short) contains the RSSI value of the remote devices found.

Here is the snippet on how it is done:

```
// Create a BroadcastReceiver for ACTION_FOUND
BroadcastReceiver receiver;
receiver = new BroadcastReceiver() {
 public void onReceive(Context context, Intent intent) {
```
` `String action = intent.getAction();
` `
` `// When discovery finds a device
` `if (BluetoothDevice.ACTION_FOUND.equals(action)) {
` `
` `// Get the BluetoothDevice object from the Intent
` `BluetoothDevice device = intent.getParcelableExtra(BluetoothDevice.EXTRA_DEVICE);
` `short rssi = intent.getShortExtra(BluetoothDevice.EXTRA_RSSI,Short.MIN_VALUE);
` `
` `// Add the name and address to an array adapter to show in a ListView
` ` mArrayAdapter.add(device.getName() + "\n" + device.getAddress() + "\n" + rssi + " db" + "\n" );
` `
` `//add notify discovery is done
` `Toast.makeText(getApplicationContext(),"Bluetooth devices discovery done...", Toast.LENGTH_SHORT).show();
` `
` ` }
```
 }
};
```

In short, we can get the signal strength of any discovered bluetooth devices, without even having to connect to those devices. Hence, 'signal strength' or more correctly, 'distance between the user and the door' verification can be done first before 'key' verification. Refer [HERE](http://smarteac.blogspot.com/2013/10/unlocking-sending-keys-and-verification.html) to see the methods we proposed earlier.

Here is the updated version of the App (remove the RSSI values display through toast, put them into the list view instead).

![](http://3.bp.blogspot.com/-c6YGzMYMgJ4/UmYrlypOs8I/AAAAAAAAAy8/cLXFgO6KinI/s400/Screenshot-1382427596241.png)

Downloads:

[Apk](https://www.dropbox.com/s/pj4q1xzwhiht56s/DemoRSSI.apk)
[MainActivity (main code)](https://www.dropbox.com/s/gcyqiahngydn9ig/MainActivity.java)
[Project files (all)](https://www.dropbox.com/s/3avxooquvk6ezn5/DemoRSSI.rar)
