package Codegnan.WeeklyTest.AController;

import java.io.IOException;
import java.sql.*;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/starttest")
public class StartTestController extends HttpServlet {
    public void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        int id = 0;
        int exam = 0;
        HttpSession ses = req.getSession();
        ses.setMaxInactiveInterval(180 * 60);

        String idno = req.getParameter("idno");
        String examdate = req.getParameter("examDate");
        String username = req.getParameter("username");
        String output = examdate.replace('-', '_'); // table name
        String batchno = null;
        int timer = 0;

        // Validate table name to prevent SQL injection
        if (!output.matches("[0-9_]+")) {
            ses.setAttribute("permission", "Invalid exam date.");
            RequestDispatcher dispatcher = req.getRequestDispatcher("StudentDashBoard.jsp");
            dispatcher.forward(req, res);
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection c = DriverManager.getConnection("jdbc:mysql://localhost:3306/codegnan", "root", "Code@123.")) {

                // Check permission
                String permSql = "SELECT permission FROM permission WHERE idno=?";
                try (PreparedStatement pst = c.prepareStatement(permSql)) {
                    pst.setString(1, idno);
                    try (ResultSet rs = pst.executeQuery()) {
                        if (rs.next() && "yes".equals(rs.getString("permission"))) {
                            id++;
                        }
                    }
                }

                // Get batch number
                String batchSql = "SELECT batchno FROM registration WHERE idno=?";
                try (PreparedStatement pst = c.prepareStatement(batchSql)) {
                    pst.setString(1, idno);
                    try (ResultSet rs = pst.executeQuery()) {
                        if (rs.next()) {
                            batchno = rs.getString("batchno");
                        }
                    }
                }

                // Get timer
                String timeSql = "SELECT time FROM batchdatetime WHERE batch=? AND date=?";
                try (PreparedStatement pst = c.prepareStatement(timeSql)) {
                    pst.setString(1, batchno);
                    pst.setString(2, output);
                    try (ResultSet rs = pst.executeQuery()) {
                        if (rs.next()) {
                            timer = rs.getInt("time");
                        }
                    }
                }

                // Check if exam already attempted
                String attemptSql = "SELECT examdate FROM result WHERE idno=?";
                try (PreparedStatement pst = c.prepareStatement(attemptSql)) {
                    pst.setString(1, idno);
                    try (ResultSet rs = pst.executeQuery()) {
                        while (rs.next()) {
                            if (output.equals(rs.getString("examdate"))) {
                                exam++;
                            }
                        }
                    }
                }

                if (id == 0) {
                    ses.setAttribute("permission", "You don't have permission to write exam please get permission from mentor.");
                    RequestDispatcher dispatcher = req.getRequestDispatcher("StudentDashBoard.jsp");
                    dispatcher.forward(req, res);
                    return;
                } else if (exam != 0) {
                    ses.setAttribute("permission", "You already attempted the exam on this date.");
                    RequestDispatcher dispatcher = req.getRequestDispatcher("StudentDashBoard.jsp");
                    dispatcher.forward(req, res);
                    return;
                }

                try (Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/" + batchno, "root", "Code@123.")) {
                    DatabaseMetaData dbm = con.getMetaData();
                    try (ResultSet r = dbm.getTables(null, null, output, null)) {
                        if (r.next()) {
                            ses.setAttribute("examdt", output);
                            ses.setAttribute("batchno", batchno);
                            ses.setAttribute("timer", timer);
                            System.out.println(output);
                            System.out.println(batchno);
                            System.out.println(timer);
                            RequestDispatcher dispatcher = req.getRequestDispatcher("ExamInstructions.jsp");
                            dispatcher.forward(req, res);
                        } else {
                            ses.setAttribute("permission", "Exam is not available on this date please enter valid one.");
                            RequestDispatcher dispatcher = req.getRequestDispatcher("StudentDashBoard.jsp");
                            dispatcher.forward(req, res);
                        }
                    }
                }

            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
    }
}
