/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package DB;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.sql.*;

/**
 *
 * @author Raqib
 */

@WebServlet("/Contact")

public class contactServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String message = request.getParameter("message");

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                    "insert into contact_messages(name,email,message) values(?,?,?)");

            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, message);

            ps.executeUpdate();

            request.setAttribute("msg", "Message Sent Successfully!");

            RequestDispatcher rd = request.getRequestDispatcher("Contact.jsp");
            rd.forward(request, response);

        } catch (Exception e) {

            e.printStackTrace();

        }

    }

}
