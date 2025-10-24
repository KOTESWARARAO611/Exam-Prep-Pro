package Codegnan.WeeklyTest.AController;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Codegnan.WeeklyTest.BModel.StudentLoginModel;
import Codegnan.WeeklyTest.CServices.StudentLoginServices;

@WebServlet("/studentlogin")
public class StudentLoginController extends HttpServlet {
    public void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String idno = req.getParameter("idno");
        String password = req.getParameter("password");

        StudentLoginModel slm = new StudentLoginModel(idno, password);
        StudentLoginServices sls = new StudentLoginServices();

        ArrayList<String> examdate = new ArrayList<>();
        ArrayList<Integer> obtainedmarks = new ArrayList<>();
        ArrayList<Integer> totalmarks = new ArrayList<>();

        try {
            int count = sls.studentLogin(slm);
            String username = sls.username();

            if (count > 0) {
                Class.forName("com.mysql.cj.jdbc.Driver");
                try (Connection c = DriverManager.getConnection("jdbc:mysql://localhost:3306/codegnan", "root", "Code@123.");
                     PreparedStatement pst = c.prepareStatement("SELECT obtainedmarks, totalmarks, examdate FROM result WHERE idno=?")) {

                    pst.setString(1, idno);
                    try (ResultSet rs = pst.executeQuery()) {
                        while (rs.next()) {
                            examdate.add(rs.getString("examdate"));
                            obtainedmarks.add(rs.getInt("obtainedmarks"));
                            totalmarks.add(rs.getInt("totalmarks"));
                        }
                    }
                }

                HttpSession session = req.getSession();
                session.setMaxInactiveInterval(180 * 60);
                session.setAttribute("idno", idno);
                session.setAttribute("username", username);
                session.setAttribute("examdate", examdate);
                session.setAttribute("obtainedmarks", obtainedmarks);
                session.setAttribute("totalmarks", totalmarks);

                RequestDispatcher rd = req.getRequestDispatcher("StudentDashBoard.jsp");
                rd.forward(req, res);

            } else {
                req.setAttribute("credentials_result", "Invalid credentials.");
                RequestDispatcher rd = req.getRequestDispatcher("StudentLogin.jsp");
                rd.forward(req, res);
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
    }
}
