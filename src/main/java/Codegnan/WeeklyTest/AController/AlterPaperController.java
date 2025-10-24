package Codegnan.WeeklyTest.AController;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.PreparedStatement;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Codegnan.WeeklyTest.BModel.SetQuestionsModel;

@WebServlet("/alterpaper")
public class AlterPaperController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) 
            throws ServletException, IOException {
        
        String batch = req.getParameter("batch");
        String date = req.getParameter("examDate");
        String qno  = req.getParameter("qno");
        String date1 = date.replace("-", "_");   // table name
        ArrayList<SetQuestionsModel> aq = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection c = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3306/" + batch, "root", "Code@123.");
                 PreparedStatement ps = c.prepareStatement("SELECT * FROM " + date1 + " WHERE qno = ?")) {
                
                ps.setString(1, qno);
                ResultSet rs = ps.executeQuery();

                while (rs.next()) {
                    aq.add(new SetQuestionsModel(
                        rs.getString("question"),
                        rs.getString("opt1"),
                        rs.getString("opt2"),
                        rs.getString("opt3"),
                        rs.getString("opt4"),
                        rs.getString("correctanswer")
                    ));
                }

                if (aq.isEmpty()) {
                    // No question found
                    req.setAttribute("res", "No question found for the given Question Number.");
                    RequestDispatcher rd = req.getRequestDispatcher("AlterPaper.jsp");
                    rd.forward(req, res);
                } else {
                    // Question(s) found
                    req.setAttribute("q", aq);
                    req.setAttribute("batch", batch);
                    req.setAttribute("date", date1);
                    req.setAttribute("qno", qno);
                    RequestDispatcher rd = req.getRequestDispatcher("UpdateQuestion.jsp");
                    rd.forward(req, res);
                }
            }

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            req.setAttribute("res", "Error occurred while fetching the question.");
            RequestDispatcher rd = req.getRequestDispatcher("AlterPaper.jsp");
            rd.forward(req, res);
        }
    }
}
