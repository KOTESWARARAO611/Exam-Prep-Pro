package Codegnan.WeeklyTest.AController;

import java.io.IOException;
import java.sql.*;
import java.util.LinkedList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import Codegnan.WeeklyTest.BModel.PerformanceModel;

@WebServlet("/topstudents")
public class TopStudentsController extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res) 
            throws ServletException, IOException {

        String batch = req.getParameter("batch"); 
        String numberStr = req.getParameter("number");
        int number = 0;
        try {
            number = Integer.parseInt(numberStr);
        } catch (NumberFormatException e) {
            number = 10; // default limit if parsing fails
        }

        LinkedList<PerformanceModel> topstd = new LinkedList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/codegnan", "root", "Code@123.")) {

                // Aggregate marks per student in batch
                String query = "SELECT idno, SUM(obtainedmarks) AS obtainedmarks, SUM(totalmarks) AS totalmarks "
                             + "FROM result "
                             + "WHERE batch = ? "
                             + "GROUP BY idno "
                             + "LIMIT " + number;
                try (PreparedStatement st = con.prepareStatement(query)) {
                    st.setString(1, batch);
                    try (ResultSet rs = st.executeQuery()) {
                        while (rs.next()) {
                            String id = rs.getString("idno");
                            String name = null;

                            // Get username for student
                            try (PreparedStatement s = con.prepareStatement("SELECT username FROM registration WHERE idno=?")) {
                                s.setString(1, id);
                                try (ResultSet r = s.executeQuery()) {
                                    if (r.next()) {
                                        name = r.getString("username");
                                    }
                                }
                            }

                            int obtainedMarks = rs.getInt("obtainedmarks");
                            int totalMarks = rs.getInt("totalmarks");

                            topstd.add(new PerformanceModel(id, name, obtainedMarks, totalMarks));
                        }
                    }
                }
            }

            req.setAttribute("topstd", topstd);
            req.getRequestDispatcher("TopStudents.jsp").forward(req, res);

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            res.getWriter().println("Database error: " + e.getMessage());
        }
    }
}
