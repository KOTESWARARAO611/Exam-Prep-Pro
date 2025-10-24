package Codegnan.WeeklyTest.AController;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.LinkedList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Codegnan.WeeklyTest.BModel.PerformanceModel;

@WebServlet("/performance")
public class PerformancereportController extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res) 
            throws ServletException, IOException {

        String batch = req.getParameter("batch"); 
        String date = req.getParameter("date");
        String convertedDate = date.replace("-", "_"); // convert date to match DB format

        LinkedList<PerformanceModel> performance = new LinkedList<>();

        Connection con = null;
        PreparedStatement st = null;
        PreparedStatement s = null;
        ResultSet rs = null;
        ResultSet r = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/codegnan", "root", "Code@123."
            );

            st = con.prepareStatement("SELECT * FROM result WHERE batch=? AND examdate=?");
            st.setString(1, batch);
            st.setString(2, convertedDate);
            rs = st.executeQuery();

            s = con.prepareStatement("SELECT username FROM registration WHERE idno=?");

            while (rs.next()) {
                String id = rs.getString("idno");

                String name = null;
                s.setString(1, id);
                r = s.executeQuery();
                if (r.next()) {
                    name = r.getString("username");
                }
                if (r != null) r.close();

                int obtainedMarks = rs.getInt("obtainedmarks");
                int totalMarks = rs.getInt("totalmarks");

                performance.add(new PerformanceModel(id, name, obtainedMarks, totalMarks));
            }

            req.setAttribute("performance", performance);
            req.getRequestDispatcher("PerfomenceReport.jsp").forward(req, res);

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            res.getWriter().println("Database error: " + e.getMessage());
        } finally {
            try {
                if (rs != null) rs.close();
                if (st != null) st.close();
                if (s != null) s.close();
                if (con != null) con.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}
