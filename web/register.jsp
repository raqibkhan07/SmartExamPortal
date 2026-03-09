<!DOCTYPE html>
<html>
    <head>

        <title>Student Registration</title>

        <style>

            body{
                margin:0;
                font-family:Arial;
                background:#f5f6fa;
            }

            /* Top Navbar */

            .navbar{
                background:#0a0a0a;
                color:white;
                text-align:center;
                padding:18px;
                font-size:26px;
                font-weight:bold;
            }

            /* Main Container */

            .container{
                display:flex;
                justify-content:center;
                align-items:center;
                height:80vh;
                margin-top: 30px;
            }

            /* Registration Box */

            .box{
                width:650px;
                background:white;
                padding:50px;
                box-shadow:0 5px 20px rgba(0,0,0,0.2);
                border-radius:8px;
                font-size:22px;
                font-weight:bold;
                 margin-top:40px;
            }
            .box h1{
                margin-top:-20px;
                text-align: center;
            }

       

            /* Input Fields */

            input{
                width:100%;
                padding:10px;
                margin:8px 0;
                border:1px solid #ccc;
                border-radius:4px;
            }
            

            /* Register Button */

            button{
                width:100%;
                padding:12px;
                background:#0a0a23;
                color:white;
                border:none;
                border-radius:4px;
                font-size:16px;
                cursor:pointer;
                margin-top:10px;
            }

            button:hover{
                background:#1c1c3a;
            }

        </style>

    </head>

    <body>

        <div class="navbar">
            Online Exam System
        </div>

        <div class="container">

            <div class="box">
                <h1>  Student Registration</h1>

                    <form action="registerServlet" method="post">

                        Name
                        <input type="text" name="name" required>

                        Email
                        <input type="email" name="email" required>

                        Password
                        <input type="password" name="password" required>

                        Mobile Number
                        <input type="text" name="mobile">

                        Course
                        <input type="text" name="course">

                        College
                        <input type="text" name="college">

                        <button type="submit">Register</button>

                    </form>
                <p>Already Registered? <a href="login.jsp">Login here</a></p>


            </div>

        </div>

    </body>
</html>