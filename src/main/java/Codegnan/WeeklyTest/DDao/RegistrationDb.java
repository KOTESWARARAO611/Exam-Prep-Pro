package Codegnan.WeeklyTest.DDao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class RegistrationDb {
	DBConnection con = new DBConnection();
	Connection connection = con.getConnection();

	public void setData(String username,String idno,String batchno,String password) throws SQLException {
		String query="insert into registration (username,idno,batchno,password) values(?,?,?,?)";
		PreparedStatement st=connection.prepareStatement(query);
		st.setString(1, username);
		st.setString(2, idno);
		st.setString(3, batchno);
		st.setString(4, password);
		st.executeUpdate();
		PreparedStatement st1=connection.prepareStatement("insert into permission(idno) values(?)");
		st1.setString(1, idno);
		st1.executeUpdate();
	}

	public ResultSet getData() throws SQLException {
		Statement st=connection.createStatement();
		ResultSet rs=st.executeQuery("select * from registration");
		return rs;
	}

	public void updateData() {

	}

	public void deleteData() {

	}
}
