package Codegnan.WeeklyTest.CServices;

import java.sql.ResultSet;
import java.sql.SQLException;

import Codegnan.WeeklyTest.DDao.MentorLoginDb;
import Codegnan.WeeklyTest.BModel.MentorLoginModel;

public class MentorLoginServices {
	String mentorname;
	public int mentortLogin(MentorLoginModel mlm) throws SQLException {
		String username=mlm.getUsername();
		String password=mlm.getPassword();
		MentorLoginDb sld=new MentorLoginDb();
		ResultSet rs=sld.getData();
		int count=0;
		while(rs.next()) {
			System.out.println(rs.getString("idno"));
			if(username.equals(rs.getString("idno")) && password.equals(rs.getString("password"))) {
				count++;
				mentorname=rs.getString("name");
			}
		}
		return count;
	}
	public String mentorname() {
		return mentorname;
	}
}
