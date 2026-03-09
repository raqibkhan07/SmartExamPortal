package DB;

/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
import DB.DBConnection;
import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.sql.*;

/**
 *
 * @author Raqib
 */


public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String role = request.getParameter("role");

        try {

            Connection con = DBConnection.getConnection();

            if (role.equals("admin")) {

                if (email.equals("admin@gmail.com") && password.equals("admin123")) {

                    response.sendRedirect("adminHome.jsp");

                } else {

                    response.getWriter().println("Invalid Admin Login");

                }

            } else {

                PreparedStatement ps = con.prepareStatement(
                        "select * from users where email=? and password=?");

                ps.setString(1, email);
                ps.setString(2, password);

                ResultSet rs = ps.executeQuery();

                if (rs.next()) {
                    //session create
                    HttpSession session=request.getSession();
                    session.setAttribute("email", email);

                    response.sendRedirect("studentHome.jsp");

                } else {

                    response.getWriter().println("Invalid Student Login");

                }

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

    }

}
