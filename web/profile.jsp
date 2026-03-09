<%-- 
    Document   : profile
    Created on : 6 Mar, 2026, 2:57:11 PM
    Author     : Raqib
--%>

<%@page import="java.sql.*"%>
<%@page import="DB.DBConnection"%>

<!DOCTYPE html>
<html>
    <head>

        <title>My Profile</title>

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

            /* Profile Card */

            .card{
                width:500px;
                background:white;
                padding:30px;
                box-shadow:0 0 10px gray;
                border-radius:8px;
                display: flex;
            }
            .photo{
                width: 40%;
                text-align: center;
            }
            .photo img{
                width: 150px;
                height: 150px;
                border-radius:50%;
                object-fit: cover;
            }
            .details{
                width: 60%;
            }

            .row{
                margin-bottom:15px;
                font-size:18px;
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

        <!-- Side bar -->

        <div class="sidebar">

            <h2>Student Panel</h2>

            <a href="studentHome.jsp">
                <i class="fa fa-home"></i> Dashboard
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


        <!-- Nav bar -->

        <div class="navbar">

            <h3>My Profile</h3>

        </div>


        <!-- Main -->

        <div class="main">

            <div class="card">

                <h2>Student Profile</h2>

                <%

                    String email = (String) session.getAttribute("email");

                    try {

                        Connection con = DBConnection.getConnection();

                        PreparedStatement ps = con.prepareStatement(
                                "select * from users where email=?");

                        ps.setString(1, email);

                        ResultSet rs = ps.executeQuery();

                        if (rs.next()) {

                %>
                <!-- photo -->
                <div class="photo">
                    <img src="images/<%=rs.getString("photo")%>" width="150">
                </div>
                <div class="details">

                <div class="row">
                    <b>Name:</b> <%=rs.getString("name")%>
                </div>

                <div class="row">
                    <b>Email:</b> <%=rs.getString("email")%>
                </div>

                <div class="row">
                    <b>Password:</b> <%=rs.getString("password")%>
                </div>
                
                <div class="row">
                    <b>Mobile:</b> <%=rs.getString("mobile")%>
                </div>

                <div class="row">
                    <b>Course:</b> <%=rs.getString("course")%>
                </div>

                <div class="row">
                    <b>College:</b> <%=rs.getString("college")%>
                </div>
                </div>

                <%

                        }

                    } catch (Exception e) {

                        e.printStackTrace();

                    }

                %>

            </div>

        </div>


        <!-- Footer -->

        <div class="footer">

            © 2026 SmartExam Portal | Developed by Raqib Khan

        </div>

    </body>
</html>
