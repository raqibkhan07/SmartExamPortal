<%-- 
    Document   : logout
    Created on : 6 Mar, 2026, 1:50:55 PM
    Author     : Raqib
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>


<%
    session.invalidate();
%>

<!DOCTYPE html>
<html>
    <head>

        <title>Logout</title>

        <style>

            body{
                margin:0;
                font-family:Arial;
                background:#f4f6f9;
            }

            /* Navbar */

            .navbar{
                background:#0b2b52;
                color:white;
                padding:15px;
                text-align:center;
            }

            /* Main */

            .main{
                text-align:center;
                margin-top:120px;
            }

            .card{
                display:inline-block;
                background:white;
                padding:40px;
                text-align:center;
                border-radius:8px;
                box-shadow:0 0 10px rgba(0,0,0,0.2);
            }

            button{
                background:#0b2b52;
                color:white;
                padding:12px 25px;
                border:none;
                cursor:pointer;
                margin-top:15px;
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

        <!-- Navbar -->

        <div class="navbar">

            <h2>Online Exam System</h2>

        </div>


        <!-- Logout Message -->

        <div class="main">

            <div class="card">

                <h2>Logout Successful</h2>

                <p>You have successfully logged out.</p>

                <p>Redirecting to Home page in <span id="count">5</span> seconds...</p>

                <a href="login.jsp">
                    <button>Login Now</button>
                </a>

            </div>

        </div>


        <!-- Footer -->

        <div class="footer">

            © 2026 Online Exam System | Developed by Raqib Khan

        </div>


        <!-- Countdown Script -->

        <script>

            let time = 5;
                    let timer = setInterval(function(){

                    time--;
                            document.getElementById("count").innerHTML = time;
                            if (time <= 0){

                    clearInterval(timer);
                            window.location.href = "index.html";
                    }

                    }, 1000);

        </script>

    </body>
</html>