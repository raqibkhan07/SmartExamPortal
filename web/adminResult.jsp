<%-- 
    Document   : adminResult
    Created on : 7 Mar, 2026, 10:32:09 AM
    Author     : Raqib
--%>

<%@page import="java.sql.*"%>
<%@page import="DB.DBConnection"%>

<!DOCTYPE html>
<html>
    <head>

        <title>All Results</title>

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

            /* Table */

            table{
                width:100%;
                border-collapse:collapse;
                background:white;
            }

            th,td{
                padding:12px;
                border:1px solid #ccc;
                text-align:center;
            }

            th{
                background:#0b2b52;
                color:white;
            }

            /* Search */

            .search{
                margin-bottom:20px;
            }

            .search input{
                padding:8px;
                width:250px;
            }

            .pass{
                color:green;
                font-weight:bold;
            }

            .fail{
                color:red;
                font-weight:bold;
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
                <i class="fa fa-home"></i> Home
            </a>

            <a href="addQuestion.jsp">
                <i class="fa fa-plus"></i> Add Question
            </a>

            <a href="viewQuestions.jsp">
                <i class="fa fa-list"></i> Questions
            </a>

            <a href="studentList.jsp">
                <i class="fa fa-users"></i> Students
            </a>

            <a href="adminResults.jsp">
                <i class="fa fa-chart-bar"></i> Results
            </a>

            <a href="logout.jsp">
                <i class="fa fa-sign-out-alt"></i> Logout
            </a>

        </div>


        <!-- Navbar -->

        <div class="navbar">

            <h3>All Students Results</h3>

        </div>


        <div class="main">

            <!-- Search -->

            <div class="search">

                <form method="get">

                    <input type="text" name="email" placeholder="Search by Email">

                    <button type="submit">Search</button>

                </form>

            </div>


            <table>

                <tr>

                    <th>ID</th>
                    <th>Email</th>
                    <th>Score</th>
                    <th>Total</th>
                    <th>Percentage</th>
                    <th>Status</th>
                  

                </tr>

                <%

                    String email = request.getParameter("user_email");

                    Connection con = DBConnection.getConnection();

                    PreparedStatement ps;

                    if (email != null && !email.equals("")) {

                        ps = con.prepareStatement("select * from result where user_email=?");

                        ps.setString(1, email);

                    } else {

                        ps = con.prepareStatement("select * from result");

                    }

                    ResultSet rs = ps.executeQuery();

                    while (rs.next()) {

                        int score = rs.getInt("score");
                        int total = rs.getInt("total");

                        double percent = (score * 100.0) / total;

                %>

                <tr>

                    <td><%=rs.getInt("id")%></td>

                    <td><%=rs.getString("user_email")%></td>

                    <td><%=score%></td>

                    <td><%=total%></td>

                    <td><%=String.format("%.2f", percent)%>%</td>

                    <td>

                        <%

                            if (percent >= 40) {

                        %>

                        <span class="pass">Pass</span>

                        <%} else {

                        %>

                        <span class="fail">Fail</span>

                        <%    }

                        %>

                    </td>

                    

                </tr>

                <%

                    }

                %>

            </table>

        </div>


        <div class="footer">

            © 2026 Online Exam System | Developed by Raqib Khan

        </div>

    </body>
</html>
