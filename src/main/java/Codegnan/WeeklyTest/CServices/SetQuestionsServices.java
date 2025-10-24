package Codegnan.WeeklyTest.CServices;

import java.sql.SQLException;

import Codegnan.WeeklyTest.DDao.SetQuestionsDb;
import Codegnan.WeeklyTest.BModel.SetQuestionsModel;

public class SetQuestionsServices {
	public int setQuestionsService(SetQuestionsModel sqm) throws ClassNotFoundException, SQLException {
		SetQuestionsDb sqd=new SetQuestionsDb();
		int status=sqd.setQuestionDb(sqm);
		return status;
	}

}
