package Codegnan.WeeklyTest.CServices;

import java.sql.ResultSet;
import java.sql.SQLException;

import Codegnan.WeeklyTest.DDao.StudentLoginDb;
import Codegnan.WeeklyTest.BModel.StudentLoginModel;

public class StudentLoginServices {
	String username;
	public int studentLogin(StudentLoginModel slm) throws SQLException {
		String idno=slm.getIdno();
		String password=slm.getPassword();
		StudentLoginDb sld=new StudentLoginDb();
		ResultSet rs=sld.getData();
		int count=0;
		while(rs.next()) {
			if(idno.equals(rs.getString("idno")) && password.equals(rs.getString("password"))) {
				count++;
				username=rs.getString("username");
			}
		}
		return count;
	}
	public String username() {
		return username;
	}
}
