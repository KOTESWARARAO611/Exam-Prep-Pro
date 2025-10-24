package Codegnan.WeeklyTest.AController;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/updatepaper")
public class UpdateQuestionController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) 
            throws ServletException, IOException {

        String batch = req.getParameter("batch");
        String date  = req.getParameter("date");
        String qno   = req.getParameter("qno");
        String question = req.getParameter("question");
        String opt1 = req.getParameter("opt1");
        String opt2 = req.getParameter("opt2");
        String opt3 = req.getParameter("opt3");
        String opt4 = req.getParameter("opt4");
        String correctoption = req.getParameter("correctanswer");

        String url = "jdbc:mysql://localhost:3306/" + batch;
        String user = "root";
        String password = "Code@123.";

        String sql = "UPDATE `" + date + "` SET question=?, opt1=?, opt2=?, opt3=?, opt4=?, correctanswer=? WHERE qno=?";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection c = DriverManager.getConnection(url, user, password);
                 PreparedStatement ps = c.prepareStatement(sql)) {

                ps.setString(1, question);
                ps.setString(2, opt1);
                ps.setString(3, opt2);
                ps.setString(4, opt3);
                ps.setString(5, opt4);
                ps.setString(6, correctoption);
                ps.setString(7, qno);

                int rows = ps.executeUpdate();

                if (rows > 0) {
                	req.setAttribute("update","Question updated successfully.");
                	RequestDispatcher rd = req.getRequestDispatcher("AlterPaper.jsp");
                	rd.forward(req, res);
                } else {
                    res.getWriter().println("<h3>No question found with qno=" + qno + "</h3>");
                }
            }

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            res.getWriter().println("<h3>Error: " + e.getMessage() + "</h3>");
        	req.setAttribute("res","Question is not available.");
        	RequestDispatcher rd = req.getRequestDispatcher("AlterPaper.jsp");
        	rd.forward(req, res);
        }
    }
}
