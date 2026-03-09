<%-- 
    Document   : login
    Created on : 4 Mar, 2026, 10:09:03 AM
    Author     : Raqib
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>

        <title>SmartExam portal - Login</title>

        <style>

            body{
                margin:0;
                font-family:Arial;
                background:#f4f6f9;
            }

            .navbar{
                background:#0b2b52;
                color:white;
                padding:15px;
                text-align:center;
            }

            .main{
                align-item:center;
                margin-top:100px;
                margin-left: 750px;
            }

            .card{
                display:inline-block;
                background:white;
                padding:40px;
                border-radius:8px;
                box-shadow:0 0 10px rgba(0,0,0,0.2);
                width:350px;
                
            }

            input,select{
                width:100%;
                padding:10px;
                margin-top:10px;
                margin-bottom:15px;
                border:1px solid #ccc;
            }

            button{
                background:#0b2b52;
                color:white;
                padding:12px;
                border:none;
                cursor:pointer;
                width:100%;
            }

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

        <div class="navbar">

            <h2>SmartExam portal</h2>

        </div>


        <div class="main">

            <div class="card">

                <h2>Login</h2>

                <form action="LoginServlet" method="post">

                    <label>Email</label>

                    <input type="email" name="email" required>


                    <label>Password</label>

                    <input type="password" name="password" required>


                    <label>Login As</label>

                    <select name="role">

                        <option value="student">Student</option>

                        <option value="admin">Admin</option>

                    </select>


                    <button type="submit">Login</button>

                </form>
                 <p>New Users? <a href="register.jsp">Register here</a></p>

            </div>

        </div>


        <div class="footer">

            © 2026 SmartExam portal | Developed by Raqib Khan

        </div>

    </body>
</html>