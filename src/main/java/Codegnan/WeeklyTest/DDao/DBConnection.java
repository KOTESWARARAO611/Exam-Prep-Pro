package Codegnan.WeeklyTest.DDao;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {
    Connection c;

    public Connection getConnection() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            c = DriverManager.getConnection("jdbc:mysql://localhost:3306/codegnan", "root", "Code@123.");
        } catch (Exception e) {
            e.printStackTrace();
        }
        return c;   
    }
}
