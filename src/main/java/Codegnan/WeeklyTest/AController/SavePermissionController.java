package Codegnan.WeeklyTest.AController;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/savepermission")
public class SavePermissionController extends HttpServlet {
    public void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String[] ids = req.getParameterValues("userId");
        int saved = 0;

        Connection c = null;
        PreparedStatement st = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            c = DriverManager.getConnection("jdbc:mysql://localhost:3306/codegnan", "root", "Code@123.");

            st = c.prepareStatement("UPDATE permission SET permission='yes' WHERE idno=?");

            if (ids == null) {
                req.setAttribute("permissionsaved", "No ID selected");
            } else {
                for (String id : ids) {
                    System.out.println(id);
                    st.setString(1, id);
                    st.executeUpdate();
                    saved++;
                }
            }

            if (saved != 0) {
                req.setAttribute("permissionsaved", "Changes saved successfully.");
            }

            RequestDispatcher dispatcher = req.getRequestDispatcher("GivePermission.jsp");
            dispatcher.forward(req, res);

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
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
