<%-- 
    Document   : addQuestion
    Created on : 6 Mar, 2026, 12:40:25 PM
    Author     : Raqib
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>

        <title>Add Question</title>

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
                margin-bottom:30px;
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
                display:flex;
                justify-content:space-between;
                align-items:center;
                text-align: center;
            }

            /* Main */

            .main{
                margin-left:230px;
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
                cursor:pointer;
                font-size:16px;
            }

            button:hover{
                background:#153b73;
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

            <h2>Admin Panel</h2>

            <a href="adminHome.jsp">
                <i class="fa fa-home"></i> Dashboard
            </a>

            <a href="addQuestion.jsp">
                <i class="fa fa-plus-circle"></i> Add Question
            </a>

            <a href="viewQuestions.jsp">
                <i class="fa fa-list"></i> View Questions
            </a>

            <a href="results.jsp">
                <i class="fa fa-chart-bar"></i> Results
            </a>

            <a href="logout.jsp">
                <i class="fa fa-sign-out-alt"></i> Logout
            </a>

        </div>


        <!-- Navbar -->

        <div class="navbar">

            <h3>Online Exam System - Admin</h3>

            <div>
                <i class="fa fa-user"></i> Admin
            </div>

        </div>


        <!-- Main Section -->

        <div class="main">

            <div class="card">

                <h2>Add New Question</h2>

                <form action="addQuestion" method="post">

                    <label>Question</label>

                    <textarea name="question" required></textarea>


                    <label>Option 1</label>

                    <input type="text" name="option1" required>


                    <label>Option 2</label>

                    <input type="text" name="option2" required>


                    <label>Option 3</label>

                    <input type="text" name="option3" required>


                    <label>Option 4</label>

                    <input type="text" name="option4" required>


                    <label>Correct Answer</label>

                    <input type="text" name="answer" required>


                    <button type="submit">

                        <i class="fa fa-save"></i> Save Question

                    </button>

                </form>

            </div>

        </div>


        <!-- Footer -->

        <div class="footer">

            © 2026 Online Exam System | Developed by Raqib Khan

        </div>

    </body>
</html>
