package Codegnan.WeeklyTest.AController;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/forgotpassword")
public class ForgotPasswordController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String idno = req.getParameter("Idno");
        String password = req.getParameter("password");

        System.out.println("Idno: " + idno + " | New Password: " + password);

        Connection c = null;
        PreparedStatement st = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            c = DriverManager.getConnection("jdbc:mysql://localhost:3306/codegnan", "root", "Code@123.");
            
            st = c.prepareStatement("UPDATE registration SET password=? WHERE idno=?");
            st.setString(1, password);
            st.setString(2, idno);
            
            int result = st.executeUpdate();

            if (result > 0) {
                req.setAttribute("status", " Password reset successful for " + idno);
                req.getRequestDispatcher("ForGotPassword.jsp").forward(req, res);
            } else {
                req.setAttribute("status", " No ID found: " + idno);
                req.getRequestDispatcher("ForGotPassword.jsp").forward(req, res);
            }

        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
            req.setAttribute("status", "⚠️ Error occurred: " + e.getMessage());
            req.getRequestDispatcher("ForGotPassword.jsp").forward(req, res);
        } finally {
            try {
                if (st != null) st.close();
                if (c != null) c.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}
