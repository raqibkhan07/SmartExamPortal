<%-- 
    Document   : Contact
    Created on : 6 Mar, 2026, 11:46:27 AM
    Author     : Raqib
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>

        <title>Contact Panel</title>

        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

        <style>

            body{
                margin:0;
                font-family:Arial;
                background:#f4f6f9;
            }
             .navbar{
                background:#0b2b52;
                color:white;
                padding:50px;
                text-align:center;
                font-size:28px;
                margin-left: 230px;
            }

            /* Sidebar */

            .sidebar{
                width:230px;
                height:100vh;
                background:#0b2b52;
                position:fixed;
                padding-top:20px;
                margin-top: -140px;
            }

            .sidebar h2{
                color:white;
                text-align:center;
                margin-bottom:30px;
            }

            .sidebar a{
                display:block;
                color:white;
                padding:12px;
                text-decoration:none;
                margin:10px;
                font-size:16px;
            }

            .sidebar a i{
                margin-right:10px;
            }

            .sidebar a:hover{
                background:#153b73;
            }

            /* Main Content */

            .main{
                margin-left:250px;
                padding:40px;
            }

            .card{
                background:white;
                padding:40px;
                border-radius:8px;
                box-shadow:0 0 10px rgba(0,0,0,0.2);
                width:500px;
            }

            /* Form */

            input,textarea{
                width:100%;
                padding:10px;
                margin-top:10px;
                margin-bottom:15px;
                border:1px solid #ccc;
                border-radius:4px;
            }

            button{
                background:#0b2b52;
                color:white;
                padding:12px;
                border:none;
                font-size:16px;
                cursor:pointer;
            }

            button:hover{
                background:#153b73;
            }

            .success{
                color:green;
                font-weight:bold;
                margin-bottom:15px;
            }

        </style>

    </head>

    <body>
        <div class="navbar">
            Online Exam System
        </div>

        <!-- Sidebar -->

        <div class="sidebar">

            <h2>Online Exam</h2>

            <a href="index.html">
                <i class="fa fa-home"></i> Home
            </a>

            <a href="about.jsp">
                <i class="fa fa-info-circle"></i> About
            </a>

            <a href="contact.jsp">
                <i class="fa fa-envelope"></i> Contact
            </a>

            <a href="login.jsp">
                <i class="fa fa-sign-in-alt"></i> Login
            </a>

        </div>


        <!-- Main Section -->

        <div class="main">

            <div class="card">

                <h2>Contact Us</h2>

                <!-- Success Message -->

                <%
                    String msg = (String) request.getAttribute("msg");
                    if (msg != null) {
                %>

                <p class="success"><%=msg%></p>

                <%
                    }
                %>

                <!-- Contact Form -->

                <form action="Contact" method="post">

                    <label>Name</label>
                    <input type="text" name="name" placeholder="Enter your name" required>

                    <label>Email</label>
                    <input type="email" name="email" placeholder="Enter your email" required>

                    <label>Message</label>
                    <textarea name="message" rows="5" placeholder="Write your message" required></textarea>

                    <button type="submit">
                        <i class="fa fa-paper-plane"></i> Send Message
                    </button>

                </form>

            </div>

        </div>

    </body>
</html>