package Codegnan.WeeklyTest.AController;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.LinkedList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Codegnan.WeeklyTest.BModel.VerifyPaperModel;

@WebServlet("/verifypaper")
public class PaperVerificationController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String batch = req.getParameter("batch");
        String date = req.getParameter("examDate");
        String formattedDate = date.replace("-", "_"); 
        System.out.println(batch+" "+date);
        LinkedList<VerifyPaperModel> questionpaper = new LinkedList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/" + batch, "root", "Code@123."); 
            java.sql.Statement st = con.createStatement();
            String q = "SELECT * FROM `" + formattedDate + "`"; 
            ResultSet rs = st.executeQuery(q);

            while (rs.next()) {
                String qno = rs.getString("qno");
                String question = rs.getString("question");
                String opt1 = rs.getString("opt1");
                String opt2 = rs.getString("opt2");
                String opt3 = rs.getString("opt3");
                String opt4 = rs.getString("opt4");
                String correctanswer = rs.getString("correctanswer");
                questionpaper.add(new VerifyPaperModel(qno, question, opt1, opt2, opt3, opt4, correctanswer));
            }

            req.setAttribute("questionpaper", questionpaper);
            req.getRequestDispatcher("VerifyPaper1.jsp").forward(req, res); 

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
    }
}
