package Codegnan.WeeklyTest.AController;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Codegnan.WeeklyTest.BModel.SetQuestionsModel;
import Codegnan.WeeklyTest.CServices.SetQuestionsServices;
@WebServlet("/setquestion")
public class SetQuestionsController extends HttpServlet{
	public void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException {
		String Question=req.getParameter("question");
		String opt1=req.getParameter("option1");
		String opt2=req.getParameter("option2");
		String opt3=req.getParameter("option3");
		String opt4=req.getParameter("option4");
		String correctanswer=req.getParameter("correctOption");
		SetQuestionsModel sqm=new SetQuestionsModel(Question,opt1,opt2,opt3,opt4,correctanswer);
		SetQuestionsServices sqs=new SetQuestionsServices();
		try {
			int status=sqs.setQuestionsService(sqm);
			req.setAttribute("noofquestions", status);
			req.setAttribute("status", "Question saved successfully..");
			RequestDispatcher rd = req.getRequestDispatcher("SetQuestions.jsp");
			rd.forward(req, res);
		} catch (ClassNotFoundException | SQLException e) {
			e.printStackTrace();
		}
	}
}
