package Codegnan.WeeklyTest.DDao;

import java.sql.*;
import Codegnan.WeeklyTest.BModel.SetBatchDateModel;

public class SetBatchDateDb {
    int returnStatement;

    public int setBatchDateDb(SetBatchDateModel sbdm) throws SQLException, ClassNotFoundException {
        String batch = sbdm.getBatch();  
        String d = sbdm.getDate();       
        int time = sbdm.getTime();       
        String date = d.replace("-", "_");

        System.out.println("in DB");
        System.out.println(batch + " " + date + " " + time);

        Class.forName("com.mysql.cj.jdbc.Driver");

        // Check if batch DB exists
        try (Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/" + batch, "root", "Code@123.")) {
            System.out.println("Database exists and connection successful!");

            try (Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/codegnan", "root", "Code@123.")) {

                // Check if entry exists
                String checkSql = "SELECT * FROM batchdatetime WHERE batch=? AND date=?";
                try (PreparedStatement pst = con.prepareStatement(checkSql)) {
                    pst.setString(1, batch);
                    pst.setString(2, date);
                    try (ResultSet rs = pst.executeQuery()) {
                        if (rs.next()) {
                            // Already exists, insert only into batchdate
                            String sql1 = "INSERT INTO batchdate (batch, date) VALUES (?, ?)";
                            try (PreparedStatement pst1 = con.prepareStatement(sql1)) {
                                pst1.setString(1, batch);
                                pst1.setString(2, date);
                                pst1.executeUpdate();
                                returnStatement = 1;
                            }
                        } else {
                            // Insert into batchdatetime
                            String sql = "INSERT INTO batchdatetime (batch, date, time) VALUES (?, ?, ?)";
                            try (PreparedStatement pst2 = con.prepareStatement(sql)) {
                                pst2.setString(1, batch);
                                pst2.setString(2, date);
                                pst2.setInt(3, time);
                                pst2.executeUpdate();
                            }
                            // Insert into batchdate
                            String sql1 = "INSERT INTO batchdate (batch, date) VALUES (?, ?)";
                            try (PreparedStatement pst3 = con.prepareStatement(sql1)) {
                                pst3.setString(1, batch);
                                pst3.setString(2, date);
                                pst3.executeUpdate();
                            }

                            // Create exam table
                            try (Connection c = DriverManager.getConnection(
                                    "jdbc:mysql://localhost:3306/" + batch, "root", "Code@123.");
                                 Statement s = c.createStatement()) {
                                String query = "CREATE TABLE `" + date + "` ("
                                        + "qno INT PRIMARY KEY AUTO_INCREMENT, "
                                        + "question TEXT, "
                                        + "opt1 TEXT, "
                                        + "opt2 TEXT, "
                                        + "opt3 TEXT, "
                                        + "opt4 TEXT, "
                                        + "correctanswer TEXT)";
                                s.executeUpdate(query);
                            }
                            returnStatement = 2;
                        }
                    }
                }

            } catch (SQLException e) {
                System.out.println("SQL Exception in checking/inserting batchdatetime");
                e.printStackTrace();
            }

        } catch (SQLException e) {
            // Database does not exist, create it
            System.out.println("Database does not exist. Creating now...");

            try (Connection conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/", "root", "Code@123.");
                 Statement st = conn.createStatement()) {

                st.executeUpdate("CREATE DATABASE " + batch);
                System.out.println("Database '" + batch + "' created successfully!");

                // Create exam table
                try (Connection cn = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3306/" + batch, "root", "Code@123.");
                     Statement sta = cn.createStatement()) {

                    String query = "CREATE TABLE `" + date + "` ("
                            + "qno INT AUTO_INCREMENT PRIMARY KEY, "
                            + "question TEXT, "
                            + "opt1 TEXT, "
                            + "opt2 TEXT, "
                            + "opt3 TEXT, "
                            + "opt4 TEXT, "
                            + "correctanswer TEXT)";
                    sta.executeUpdate(query);
                }

                // Insert into batchdatetime and batchdate
                try (Connection cnn = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3306/codegnan", "root", "Code@123.")) {

                    String sql = "INSERT INTO batchdatetime (batch, date, time) VALUES (?, ?, ?)";
                    try (PreparedStatement pst = cnn.prepareStatement(sql)) {
                        pst.setString(1, batch);
                        pst.setString(2, date);
                        pst.setInt(3, time);
                        pst.executeUpdate();
                    }

                    String sql1 = "INSERT INTO batchdate (batch, date) VALUES (?, ?)";
                    try (PreparedStatement pst = cnn.prepareStatement(sql1)) {
                        pst.setString(1, batch);
                        pst.setString(2, date);
                        pst.executeUpdate();
                    }
                    returnStatement = 2;
                }

            }
        }

        return returnStatement;
    }
}
