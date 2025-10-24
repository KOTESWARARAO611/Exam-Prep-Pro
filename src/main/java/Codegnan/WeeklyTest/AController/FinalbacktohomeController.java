package Codegnan.WeeklyTest.AController;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class FinalbacktohomeController extends HttpServlet{
	public void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException {
		String idno=req.getParameter("idno");
		String username=req.getParameter("username");
		req.setAttribute("idno", idno);
		req.setAttribute("username", username);
		RequestDispatcher rd = req.getRequestDispatcher("StudentDashBoard.jsp");
		rd.forward(req, res);

	}

}
