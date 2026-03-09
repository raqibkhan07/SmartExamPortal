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




@WebServlet("/deleteQuestion")

public class DeleteQuestionServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                    "delete from questions where id=?");

            ps.setInt(1, id);

            ps.executeUpdate();

            response.sendRedirect("viewQuestions.jsp");

        } catch (Exception e) {

            e.printStackTrace();

        }

    }

}
