---
layout: post
title: DAO and DTO
date: 2017-01-08 03:12:00 UTC
updated: 2017-01-08 03:12:00 UTC
comments: false
categories:
---

**DTO** is an abbreviation for **Data "Transfer" Object.**

- It is used to transfer the data between classes and modules of your application, typically with data/values from database. DTO should only contain private fields for your data, getters, setters and constructors. It is not recommended to add any logic methods to such classes.

**DAO** is an abbreviation for **Data "Access" Object.**

- It should have the logic for retrieving, saving and updating data in your database.

**Business Object** is the class that uses DAO and DTO. Consider this is our servlet. It also has all logics (methods to do stuff etc).

![](https://3.bp.blogspot.com/-zqlGvkCFP1I/WHGtQymv8WI/AAAAAAAABrE/vJLFYF4H4konJHbDpuR2hAnEKtLf17CLwCLcB/s640/146804.jpg)

Here is an example how the DAO and DTO interfaces would look like:

![](https://1.bp.blogspot.com/-Juw7mquIvd0/WHGqFq_nf6I/AAAAAAAABq4/QRhRej6VxXAjG_gnMm0VEMR6-43bC9FbQCLcB/s400/Capturedto.PNG)

![](https://4.bp.blogspot.com/-MfyK8RDBjUQ/WHGqScJdRXI/AAAAAAAABq8/GJQblgrS6vU7PWRQBhpMT5EbF5umuvjkgCLcB/s640/Capturedao.PNG)

[▶ Watch the video on YouTube](https://www.youtube.com/watch?v=9fVQ_mvzV48)

[▶ Watch the video on YouTube](https://www.youtube.com/watch?v=1ui5yVMivTo)
