package Codegnan.WeeklyTest.AController;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import Codegnan.WeeklyTest.BModel.GetQuestions;

@WebServlet("/starttestexamdate")
public class StartExamController extends HttpServlet {

    public void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String examdate = req.getParameter("examdate");
        String batchno = req.getParameter("batchno");
        String timer = req.getParameter("timer");
        int time = Integer.parseInt(timer);
        System.out.println("Exam Date: " + examdate);
        System.out.println("batch no: " + batchno);
        ArrayList<GetQuestions> list = new ArrayList<>();

        try (Connection c = DriverManager.getConnection("jdbc:mysql://localhost:3306/"+batchno, "root", "Code@123.");
             Statement st = c.createStatement();
             ResultSet rs = st.executeQuery("SELECT * FROM `" + examdate + "`")) {  

            while (rs.next()) {
                list.add(new GetQuestions(
                    rs.getString("question"),
                    rs.getString("opt1"),
                    rs.getString("opt2"),
                    rs.getString("opt3"),
                    rs.getString("opt4"),
                    rs.getString("correctanswer")
                ));
                System.out.println("Fetched Question: " + rs.getString("question"));
            }

            HttpSession session = req.getSession();
            session.setMaxInactiveInterval(180 * 60);
            session.setAttribute("list", list); 
            session.setAttribute("examdt", examdate);
            session.setAttribute("timer", time);
            if (list.isEmpty()) {
            	req.setAttribute("noquestion","No Question found please ask mentor to set questions.");
            	RequestDispatcher dispatcher = req.getRequestDispatcher("ExamInstructions1.jsp");
                dispatcher.forward(req, res);
            } else {
            	RequestDispatcher dispatcher = req.getRequestDispatcher("ExamUI.jsp");
                dispatcher.forward(req, res);
            }

        } catch (SQLException e) {
            e.printStackTrace();
            res.getWriter().println("Error loading exam data.");
        }
    }
}
