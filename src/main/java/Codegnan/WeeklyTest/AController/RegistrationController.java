package Codegnan.WeeklyTest.AController;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Codegnan.WeeklyTest.BModel.RegistrationModel;
import Codegnan.WeeklyTest.CServices.RegistrationService;

@WebServlet("/registration")
public class RegistrationController extends HttpServlet {
	public void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException {
		String username=req.getParameter("username");
		String idno=req.getParameter("idno");
		String batchno=req.getParameter("batchno");
		String password=req.getParameter("password");
		RegistrationModel rm=new RegistrationModel(username,idno,batchno,password);
		RegistrationService rs=new RegistrationService();
		try {
			String resultStatement=rs.registration(rm);
			req.setAttribute("result", resultStatement);
			 RequestDispatcher rd = req.getRequestDispatcher("StudentLogin.jsp");
		        rd.forward(req, res);
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}
}
