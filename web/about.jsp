<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>

        <title>About Panel</title>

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
            }

            h1{
                color:#0b2b52;
            }

            p{
                font-size:18px;
                line-height:1.7;
            }

        </style>

    </head>

    <body>
       <div class="navbar">
            Online Exam System
        </div>

        <div class="sidebar">

            <h2>Online Exam</h2>

            <a href="index.html">
                <i class="fa fa-home"></i> Home
            </a>

            <a href="about.jsp">
                <i class="fa fa-info-circle"></i> About
            </a>

            <a href="Contact.jsp">
                <i class="fa fa-envelope"></i> Contact
            </a>

            <a href="login.jsp">
                <i class="fa fa-sign-in-alt"></i> Login
            </a>

        </div>


        <div class="main">

            <div class="card">

                <h1>About Online Exam System</h1>

                <p>
                    Online Exam System is a web based platform designed to conduct
                    examinations online in a secure and efficient way.
                </p>

                <p>
                    Students can register, login and take exams from anywhere.
                    The system automatically evaluates answers and generates results instantly.
                </p>

                <p>
                    This project is developed using Java, JSP, Servlet and MySQL database
                    to simplify the examination process.
                </p>

            </div>

        </div>

    </body>
</html>