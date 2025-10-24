package Codegnan.WeeklyTest.AController;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
@WebServlet("/mentorlogout")
public class MentorLogoutController extends HttpServlet{
	public void doGet(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException {
		HttpSession session = req.getSession(false);
		if (session != null) {
		    session.removeAttribute("username");
		    session.invalidate();
		}
		RequestDispatcher rd = req.getRequestDispatcher("index.jsp");
        rd.forward(req, res);
	}
}