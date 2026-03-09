<%-- 
    Document   : myResult
    Created on : 6 Mar, 2026, 3:07:38 PM
    Author     : Raqib
--%>

<%@page import="java.sql.*"%>
<%@page import="DB.DBConnection"%>

<!DOCTYPE html>
<html>
    <head>

        <title>My Result</title>

        <style>

            body{
                font-family:Arial;
                background:#f4f6f9;
            }

            .container{
                width:700px;
                margin:auto;
                background:white;
                padding:30px;
                box-shadow:0 0 10px gray;
            }

            table{
                width:100%;
                border-collapse:collapse;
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

        </style>

    </head>

    <body>

        <div class="container">

            <h2>My Exam Results</h2>

            <table>

                <tr>

                    <th>ID</th>
                    <th>user_email</th>
                    <th>Score</th>
                    

                </tr>

                <%

                    String email = (String) session.getAttribute("email");

                    try {

                        Connection con = DBConnection.getConnection();

                        PreparedStatement ps = con.prepareStatement(
                                "select * from result where email=?");

                        ps.setString(1, email);

                        ResultSet rs = ps.executeQuery();

                        while (rs.next()) {

                %>

                <tr>

                    <td><%=rs.getInt("id")%></td>

                    <td><%=rs.getInt("user_email")%></td>

                    <td><%=rs.getInt("score")%></td>

                    

                </tr>

                <%

                        }

                    } catch (Exception e) {

                        e.printStackTrace();

                    }

                %>

            </table>

        </div>

    </body>
</html>
