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

public class SubmitExamServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int score = 0;
        int total = 0;

        HttpSession session = request.getSession();

        String email = (String) session.getAttribute("email");

        try {

            Connection con = DBConnection.getConnection();

            Statement st = con.createStatement();

            ResultSet rs = st.executeQuery("select * from questions");

            while (rs.next()) {

                total++;

                String correct = rs.getString("answer");

                String studentAnswer = request.getParameter("q" + rs.getInt("id"));

                if (correct.equals(studentAnswer)) {

                    score++;

                }

            }

            /* SAVE RESULT */
            PreparedStatement ps = con.prepareStatement(
                    "insert into result(user_email,score,total) values(?,?,?)");

            ps.setString(1, email);
            ps.setInt(2, score);
            ps.setInt(3, total);
            

            ps.executeUpdate();

            response.sendRedirect("studentHome.jsp");

        } catch (Exception e) {

            e.printStackTrace();

        }

    }

}
