<%-- 
    Document   : studentHome
    Created on : 6 Mar, 2026, 2:38:28 PM
    Author     : Raqib
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>

        <title>SmartExam portal - Student Panel</title>

        <link rel="stylesheet"
              href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

        <style>

            body{
                margin:0;
                font-family:Arial;
                background:#f4f6f9;
            }

            /* Sidebar */

            .sidebar{
                width:230px;
                height:100vh;
                background:#0b2b52;
                position:fixed;
                padding-top:20px;
            }

            .sidebar h2{
                color:white;
                text-align:center;
            }

            .sidebar a{
                display:block;
                color:white;
                padding:12px;
                text-decoration:none;
                margin:10px;
            }

            .sidebar a i{
                margin-right:10px;
            }

            .sidebar a:hover{
                background:#153b73;
            }

            /* Navbar */

            .navbar{
                margin-left:230px;
                background:#0b2b52;
                color:white;
                padding:15px;
            }

            /* Main */

            .main{
                margin-left:230px;
                padding:40px;
            }

            /* Cards */

            .card-container{
                display:flex;
                gap:30px;
            }

            .card{
                background:white;
                padding:30px;
                width:200px;
                text-align:center;
                box-shadow:0 0 10px rgba(0,0,0,0.2);
                border-radius:8px;
            }

            /* Footer */

            .footer{
                position:fixed;
                bottom:0;
                width:100%;
                background:#0b2b52;
                color:white;
                text-align:center;
                padding:10px;
            }

        </style>

    </head>

    <body>

        <!-- Sidebar -->

        <div class="sidebar">

            <h2> Student Panel</h2>

            <a href="profile.jsp">
                <i class="fa fa-user"></i> My Profile
            </a>

            <a href="exam.jsp">
                <i class="fa fa-pencil-alt"></i> Start Exam
            </a>
            <a href="myResult.jsp">
                <i class="fa fa-chart-bar"></i> My Result
            </a>

            <a href="logout.jsp">
                <i class="fa fa-sign-out-alt"></i> Logout
            </a>

        </div>


        <!-- Navbar -->

        <div class="navbar">

            <h3>Welcome Student</h3>

        </div>


        <!-- Main -->

        <div class="main">

            <h2>Student Dashboard</h2>

            <div class="card-container">

                <div class="card">
                    <i class="fa fa-pencil-alt fa-2x"></i>
                    <h3>Start Exam</h3>
                    <p>Attempt your exam</p>
                </div>

                <div class="card">
                    <i class="fa fa-user fa-2x"></i>
                    <h3>My Profile</h3>
                    <p>View your profile</p>
                </div>

                <div class="card">
                    <i class="fa fa-chart-bar fa-2x"></i>
                    <h3>My Result</h3>
                    <p>Check exam result</p>
                </div>

            </div>

        </div>


        <!-- Footer -->

        <div class="footer">

            © 2026 SmartExam portal | Developed by Raqib Khan

        </div>

    </body>
</html>