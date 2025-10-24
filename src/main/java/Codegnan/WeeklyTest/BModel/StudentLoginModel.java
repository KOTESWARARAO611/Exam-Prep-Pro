package Codegnan.WeeklyTest.BModel;

public class StudentLoginModel {
	String idno;
	String password;
	public StudentLoginModel(String idno,String password){
		this.idno=idno;
		this.password=password;
	}
	public String getIdno() {
		return idno;
	}
	public void setIdno(String idno) {
		this.idno = idno;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	
}
