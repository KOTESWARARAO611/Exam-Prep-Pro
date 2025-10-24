package Codegnan.WeeklyTest.BModel;

public class FetchUsersModel {
	private String idno;
	private String name;
	public FetchUsersModel(String idno, String name) {
		super();
		this.idno = idno;
		this.name = name;
	}
	public String getIdno() {
		return idno;
	}
	public void setIdno(String idno) {
		this.idno = idno;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	
}
