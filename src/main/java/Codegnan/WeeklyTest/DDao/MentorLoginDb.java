package Codegnan.WeeklyTest.DDao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class MentorLoginDb {
    DBConnection con = new DBConnection();
    Connection connection = con.getConnection();

    public ResultSet getData() throws SQLException {
        PreparedStatement pst = connection.prepareStatement("SELECT * FROM mentorlogin");
        return pst.executeQuery();
    }
}
