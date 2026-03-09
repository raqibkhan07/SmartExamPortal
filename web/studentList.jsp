<%-- 
    Document   : studentList
    Created on : 6 Mar, 2026, 2:32:24 PM
    Author     : Raqib
--%>

<%@page import="java.sql.*"%>
<%@page import="DB.DBConnection"%>

<!DOCTYPE html>
<html>
    <head>

        <title>Student List</title>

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

            .delete{
                background:red;
                color:white;
                padding:6px 12px;
                text-decoration:none;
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
                <i class="fa fa-plus"></i> Add Question
            </a>

            <a href="viewQuestions.jsp">
                <i class="fa fa-list"></i> Questions
            </a>

            <a href="studentList.jsp">
                <i class="fa fa-users"></i> Students
            </a>

            <a href="logout.jsp">
                <i class="fa fa-sign-out-alt"></i> Logout
            </a>

        </div>


        <!-- Navbar -->

        <div class="navbar">

            <h3>Registered Students</h3>

        </div>


        <!-- Main -->

        <div class="main">

            <table>

                <tr>

                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Password</th>
                    <th>mobile</th>
                    <th>course</th>
                    <th>college</th>
                    <th>Action</th>

                </tr>

                <%

                    try {

                        Connection con = DBConnection.getConnection();

                        Statement st = con.createStatement();

                        ResultSet rs = st.executeQuery("select * from users");

                        while (rs.next()) {

                %>

                <tr>

                    <td><%=rs.getInt("id")%></td>
                    <td><%=rs.getString("name")%></td>
                    <td><%=rs.getString("email")%></td>
                    <td><%=rs.getString("password")%></td>
                     <td><%=rs.getString("mobile")%></td>
                    <td><%=rs.getString("course")%></td>
                    <td><%=rs.getString("college")%></td>

                    <td>

                        <a class="delete"
                           href="deleteStudent?id=<%=rs.getInt("id")%>">

                            Delete

                        </a>

                    </td>

                </tr>

                <%

                        }

                    } catch (Exception e) {

                        e.printStackTrace();

                    }

                %>

            </table>

        </div>


        <!-- Footer -->

        <div class="footer">

            © 2026 Online Exam System | Developed by Raqib Khan

        </div>

    </body>
</html>
