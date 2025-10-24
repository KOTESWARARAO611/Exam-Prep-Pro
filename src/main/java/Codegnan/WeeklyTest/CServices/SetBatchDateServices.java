package Codegnan.WeeklyTest.CServices;

import java.sql.SQLException;

import Codegnan.WeeklyTest.DDao.SetBatchDateDb;
import Codegnan.WeeklyTest.BModel.SetBatchDateModel;

public class SetBatchDateServices {
	public int setBatchDate(SetBatchDateModel sbdm) throws SQLException, ClassNotFoundException {
		SetBatchDateDb sbdd=new SetBatchDateDb();
		int res=sbdd.setBatchDateDb(sbdm);
		return res;
	}
}
