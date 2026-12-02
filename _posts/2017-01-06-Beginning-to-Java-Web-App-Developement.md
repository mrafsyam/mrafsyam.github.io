---
layout: post
title: Beginning to Java Web App Developement
date: 2017-01-06 10:33:14 UTC
updated: 2017-01-06 10:33:14 UTC
comments: false
categories:
---

**1. Website/Web Application**

Website is a collection of web pages that may contain text, images, audio and video.
Web Application is a website which focuses more on providing some useful functions to users.

Static Website : Static website displays static/fixed information
Dynamic Website : Dynamic website displays information that keep changing.

![](https://3.bp.blogspot.com/-UEnwInRhcag/WG9e4mTFbwI/AAAAAAAABoo/RN_mkXU6_Y8LtHVJJDwkNioGuFXtN_urwCEw/s640/website-static-vs-dynamic2.png)

![](https://3.bp.blogspot.com/-zbalCPAL7rk/WG9e57Q4BDI/AAAAAAAABos/Jp5RnSK-c9Y9qbvzZFVKY0UqPx_wB1nJwCEw/s640/website-static-vs-dynamic3.png)

|                                                                                                       |                                                                                                                   |
|:------------------------------------------------------------------------------------------------------|:------------------------------------------------------------------------------------------------------------------|
| Static Website                                                                                        | Dynamic Website                                                                                                   |
| Prebuilt content is same every time the page is loaded.                                               | Content is generated quickly and changes regularly.                                                               |
| It uses the **HTML** code for developing a website.                                                   | It uses the server side languages such as **PHP,SERVLET, JSP, and ASP.NET** etc. for developing a website.        |
| It sends exactly the same response for every request.                                                 | It may generate different HTML for each of the request.                                                           |
| The content is only changes when someone publishes and updates the file (sends it to the web server). | The page contains "server-side" code it allows the server to generate the unique content when the page is loaded. |
| Flexibility is the main advantage of static website.                                                  | Content Management System (CMS) is the main advantage of dynamic website.                                         |

**2. Hyper Text Transfer Protocol (HTTP)**

![](https://2.bp.blogspot.com/-2ty699XvQ_I/WG9fxFZY37I/AAAAAAAABow/Yg-fipi9lEMWAyM_VY_0orhTgyREM9auACLcB/s640/servlet-http4.png)

HTTP
Data communication protocol used to establish communication between client (internet browser) and web server.

HTTP Request
The information send by the client (browser) to a web server that 'requesting' for some response (data, file, info etc) from the web server using HTTP protocol

GET vs POST (Both are type HTTP Request)

[TABLE]

**3. Front End (client-side) vs Back End (server-side)**

[TABLE]

**4. Java Servlet**Servlet is a java program that run at the back end (server-side). Servlet is the program that ***listen and response*** to HTTP Request. Servlet is the one who retrieve data from the database by performing queries.

Basically, Servlet is a java class (that extends HttpServlet class from Java API).
For example, MyServlet.java (which is then compiled to MyServlet.class)

![](https://1.bp.blogspot.com/-drphRhj43oI/WG9lxkPs-hI/AAAAAAAABpE/5HDQ7R2MA3MicQPAbXOfH96dSw3-bJlfgCLcB/s640/servlet.jpg)

**5. Web Server & Servlet Container**

Web Server is a program that processes request via HTTP..
Web Server is responsible to store, process and deliver web pages to clients.

Example : Apache HTTP Server (Apache2, httpd)

A Servlet Container is a type of Web Server that host and process Java program called Servlet. Servlet Container is responsible for managing the lifecycle of servlets, mapping a URL to a particular servlet etc. Servlet Container also works as Web Server for non-java programs.

Example : Tomcat

![](https://3.bp.blogspot.com/-qEdr4x6UbN0/WG9mBpyoSyI/AAAAAAAABpI/AYWz4-x7NOAQsdFG_Yy6vIxm2QqETVPrwCLcB/s640/servlet-container1.png)

NOTE : All Servlet Containers are Web Server. However, not all Web Server are Servlet Container. Apache HTTP Server is only a Web Server and it cannot run Java Servlet at all.

Servlet Container can host many Java Servlets.

![](https://3.bp.blogspot.com/-bsTSTGVk3FA/WG9m7MF6mxI/AAAAAAAABpM/-hHLOYMGRt4rS1TGQb6jPR9XwTe3ZGN_wCLcB/s640/overview.png)

For normal Java Servlet, one Java Servlets are "mapped" to one specific URL/page.
For example,
When user open **www.ask.com/register.jsp**, regServlet is called.
When user open **www.ask.com/logout.jsp**, logoutServlet is called.

This is called Servlet Mapping and is done via Web Deployment Descriptor or using WebServlet annotation (see next)

**6. Web Deployment Descriptor (web.xml)**

This is a XML file where Servlet Container finds out which Servlet are mapped to which URL/page.

![](https://2.bp.blogspot.com/-pdiL8HoWkEQ/WG9yMlY-_jI/AAAAAAAABqA/H3Y2u5GAepYu_oEIucLZYdbHMUnSGp1qwCLcB/s640/Screenshot%2Bfrom%2B2017-01-06%2B18-31-51.png)

Example : web.xml

![](https://2.bp.blogspot.com/-buVk0llZZww/WG9t2RcjceI/AAAAAAAABpk/ujXkjigE9m87hNyIHJhbhwC0IpXLp1NMACLcB/s640/Screenshot%2Bfrom%2B2017-01-06%2B18-13-24.png)

**7. Servlet Annotation vs web.xml**

'`@WebServlet'` annotation can be used to declare a servlet instead of web.xml (especially if you have many Servlets). This annotation is processed by the Servlet Container at deployment time, and the corresponding servlet made available at the specified URL patterns (value=URL Pattern).

![](https://1.bp.blogspot.com/-rC2VfgvTW6Q/WG9u1cr_HfI/AAAAAAAABps/6RnIvEO1-Vkp7zdHWInMR9AlRwXeJDhYwCLcB/s640/Screenshot%2Bfrom%2B2017-01-06%2B18-17-46.png)

**8. Web Application Structure**

![](https://1.bp.blogspot.com/-MWqBm6lf-sg/WG9vctGBhUI/AAAAAAAABpw/OBpXZ7A2KloWLAPI3ubd_PnSr5tVUFEFQCLcB/s640/directory.JPG)
