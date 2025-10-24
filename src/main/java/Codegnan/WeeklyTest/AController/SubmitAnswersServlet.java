package Codegnan.WeeklyTest.AController;

import java.io.IOException;
import java.sql.*;
import java.util.*;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/SubmitAnswersServlet")
public class SubmitAnswersServlet extends HttpServlet {
    public void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        int totalQuestions = Integer.parseInt(req.getParameter("totalQuestions"));
        String examdate = req.getParameter("examdate");
        int correctCount = 0;

        // To hold question, user answer, and correct answer
        List<Map<String, String>> qaList = new ArrayList<>();

        for (int i = 1; i <= totalQuestions; i++) {
            String userAnswer = req.getParameter("q" + i);
            String correctAnswer = req.getParameter("correct" + i);
            String question = req.getParameter("question" + i);

            if (userAnswer == null) {
                userAnswer = "Not Answered";
            }

            // Store question and answers
            Map<String, String> qa = new HashMap<>();
            qa.put("question", question);
            qa.put("userAnswer", userAnswer);
            qa.put("correctAnswer", correctAnswer);
            qaList.add(qa);

            System.out.println("Q" + i + ": " + question + " | User = " + userAnswer + " | Correct = " + correctAnswer);

            if (userAnswer.equals(correctAnswer)) {
                correctCount++;
            }
        }

        System.out.println("Total Correct Answers: " + correctCount + "/" + totalQuestions);

        HttpSession session = req.getSession();
        session.setMaxInactiveInterval(180 * 60);
        String idno = (String) session.getAttribute("idno");
        String batch = "";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection c = DriverManager.getConnection("jdbc:mysql://localhost:3306/codegnan", "root", "Code@123.")) {

                // Get batch for user
                try (PreparedStatement pst = c.prepareStatement("SELECT batchno FROM registration WHERE idno = ?")) {
                    pst.setString(1, idno);
                    try (ResultSet rs = pst.executeQuery()) {
                        if (rs.next()) {
                            batch = rs.getString("batchno");
                        }
                    }
                }

                // Insert result
                try (PreparedStatement pst = c.prepareStatement(
                        "INSERT INTO result(idno, batch, obtainedmarks, totalmarks, examdate) VALUES (?, ?, ?, ?, ?)")) {
                    pst.setString(1, idno);
                    pst.setString(2, batch);
                    pst.setInt(3, correctCount);
                    pst.setInt(4, totalQuestions);
                    pst.setString(5, examdate);
                    pst.executeUpdate();
                }

                // Update permission
                try (PreparedStatement pst = c.prepareStatement("UPDATE permission SET permission='no' WHERE idno=?")) {
                    pst.setString(1, idno);
                    pst.executeUpdate();
                }

            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }

        // Send data to JSP
        req.setAttribute("qaList", qaList);
        req.setAttribute("correctcount", correctCount);
        req.setAttribute("totalQuestions", totalQuestions);

        RequestDispatcher rd = req.getRequestDispatcher("Results.jsp");
        rd.forward(req, res);
    }
}
