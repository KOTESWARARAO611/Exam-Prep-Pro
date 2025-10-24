package Codegnan.WeeklyTest.DDao;

import java.sql.*;
import Codegnan.WeeklyTest.BModel.SetQuestionsModel;

public class SetQuestionsDb {
    int noofquestions;
    String batch;
    String date;

    public int setQuestionDb(SetQuestionsModel sqm) throws SQLException, ClassNotFoundException {
        Class.forName("com.mysql.cj.jdbc.Driver");

        // Get latest batch and date from batchdate table
        try (Connection c = DriverManager.getConnection("jdbc:mysql://localhost:3306/codegnan", "root", "Code@123.");
             Statement st = c.createStatement();
             ResultSet rs = st.executeQuery("SELECT * FROM batchdate")) {

            while (rs.next()) {
                batch = rs.getString("batch");
                date = rs.getString("date");
            }
        }

        String question = sqm.getQuestion();
        String opt1 = sqm.getOpt1();
        String opt2 = sqm.getOpt2();
        String opt3 = sqm.getOpt3();
        String opt4 = sqm.getOpt4();
        String correctanswer = sqm.getCorrectanswer();

        // Insert question into the batch-specific table
        try (Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/" + batch, "root", "Code@123.");
             PreparedStatement pst = con.prepareStatement(
                     "INSERT INTO `" + date + "` (question, opt1, opt2, opt3, opt4, correctanswer) VALUES (?, ?, ?, ?, ?, ?)")) {

            pst.setString(1, question);
            pst.setString(2, opt1);
            pst.setString(3, opt2);
            pst.setString(4, opt3);
            pst.setString(5, opt4);
            pst.setString(6, correctanswer);
            pst.executeUpdate();

            // Count total questions
            try (PreparedStatement countStmt = con.prepareStatement("SELECT COUNT(*) FROM `" + date + "`");
                 ResultSet rsCount = countStmt.executeQuery()) {
                if (rsCount.next()) {
                    noofquestions = rsCount.getInt(1);
                }
            }
        }

        return noofquestions;
    }
}
