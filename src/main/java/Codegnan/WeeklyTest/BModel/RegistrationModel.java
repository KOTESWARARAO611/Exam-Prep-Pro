package Codegnan.WeeklyTest.BModel;

public class RegistrationModel {
	String username;
	String idno;
	String batchno;
	String password;
	public RegistrationModel(String username,String idno,String batchno,String password){
		this.username=username;
		this.idno=idno;
		this.batchno=batchno;
		this.password=password;
	}
	public String getUsername() {
		return username;
	}
	public void setUsername(String username) {
		this.username = username;
	}
	public String getIdno() {
		return idno;
	}
	public void setIdno(String idno) {
		this.idno = idno;
	}
	public String getBatchno() {
		return batchno;
	}
	public void setBatchno(String batchno) {
		this.batchno = batchno;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	
}
