package Codegnan.WeeklyTest.BModel;

public class PerformanceModel {
	String id;
	String name;
	int obtainedscore;
	int totalscore;
	
	public PerformanceModel(String id, String name, int obtainedscore, int totalscore) {
		super();
		this.id = id;
		this.name = name;
		this.obtainedscore = obtainedscore;
		this.totalscore = totalscore;
	}
	
	public String getId() {
		return id;
	}
	public void setId(String id) {
		this.id = id;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public int getObtainedscore() {
		return obtainedscore;
	}
	public void setObtainedscore(int obtainedscore) {
		this.obtainedscore = obtainedscore;
	}
	public int getTotalscore() {
		return totalscore;
	}
	public void setTotalscore(int totalscore) {
		this.totalscore = totalscore;
	}
	
}
