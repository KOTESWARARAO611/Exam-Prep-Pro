package Codegnan.WeeklyTest.AController;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Codegnan.WeeklyTest.BModel.MentorLoginModel;
import Codegnan.WeeklyTest.CServices.MentorLoginServices;

@WebServlet("/mentorlogin")
public class MentorLoginController extends HttpServlet{
	public void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException {
		String username=req.getParameter("username");
		String password=req.getParameter("password");
		MentorLoginModel mlm=new MentorLoginModel(username,password);
		MentorLoginServices mls=new MentorLoginServices();
		try {
			int count=mls.mentortLogin(mlm);
			String mentorname=mls.mentorname();
			System.out.println(count+" "+mentorname);
			if(count>0) {
				
				HttpSession session = req.getSession();
				session.setMaxInactiveInterval(180 * 60);
				 session.setAttribute("mentorname",mentorname);
				RequestDispatcher rd = req.getRequestDispatcher("MentorLoginDashBoard.jsp");
		        rd.forward(req, res);
			}else {
				req.setAttribute("status", "Invalid credentials.");
				RequestDispatcher rd = req.getRequestDispatcher("MentorLogin.jsp");
		        rd.forward(req, res);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}
}
