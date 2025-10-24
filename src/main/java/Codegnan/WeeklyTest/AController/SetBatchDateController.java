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

import Codegnan.WeeklyTest.BModel.SetBatchDateModel;
import Codegnan.WeeklyTest.CServices.SetBatchDateServices;
@WebServlet("/setbatchdate")
public class SetBatchDateController extends HttpServlet{
	public void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException {
		String batch=req.getParameter("batch");
		String date=req.getParameter("examDate");
		String t=req.getParameter("time");
		int time = Integer.parseInt(t);
		System.out.println(batch+" "+date+" "+time);
		HttpSession batchdate=req.getSession();
		batchdate.setAttribute("date", date);
		batchdate.setAttribute("batch", batch);
		SetBatchDateModel sbtm=new SetBatchDateModel(batch,date,time);
		SetBatchDateServices sbds=new SetBatchDateServices();
		try {
			int result=sbds.setBatchDate(sbtm);
			if(result==1) {
				req.setAttribute("batchdateresult", "Exam date already exist please proced...");
				req.setAttribute("value",1);
				RequestDispatcher rd = req.getRequestDispatcher("SetQuestions.jsp");
		        rd.forward(req, res);
			}else if(result==2) {
				req.setAttribute("batchdateresult", "Exam date saved successfully please proced...");
				req.setAttribute("value",1);
				RequestDispatcher rd = req.getRequestDispatcher("SetQuestions.jsp");
		        rd.forward(req, res);
			}
		} catch (SQLException | ClassNotFoundException e) {
			e.printStackTrace();
		}
	}
}
