package Codegnan.WeeklyTest.AController;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/clearbatchdate")
public class ClearBatchDateController extends HttpServlet {
    public void doPost(HttpServletRequest req, HttpServletResponse res) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection c = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/codegnan",
                "root",
                "Code@123."
            );

            PreparedStatement st = c.prepareStatement("TRUNCATE TABLE batchdate");
            st.executeUpdate();

            st.close();
            c.close();

        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
    }
}
