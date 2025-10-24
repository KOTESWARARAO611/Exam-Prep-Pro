package Codegnan.WeeklyTest.CServices;

import java.sql.ResultSet;
import java.sql.SQLException;

import Codegnan.WeeklyTest.DDao.RegistrationDb;
import Codegnan.WeeklyTest.BModel.RegistrationModel;

public class RegistrationService {

	public String registration(RegistrationModel rm) throws SQLException {
		String s="";
		RegistrationDb rd=new RegistrationDb();
		ResultSet rs=rd.getData();
		String username=rm.getUsername();
		String idno=rm.getIdno();
		String batchno=rm.getBatchno();
		String password =rm.getPassword();
		int count=0;
		while(rs.next()) {
			String id=rs.getString("idno");
			if(id.equals(idno)) {
				count++;
			}
		}
		if(count==0) {
			rd.setData(username,idno,batchno,password);
			s="Account created succesfully login here.";
		}else {
			s="User already existed login here.";
		}
		return s;
	}
	

	
}
