package Codegnan.WeeklyTest.BModel;

public class SetBatchDateModel {
	private String batch;
	private String date;
	private int time;
	public SetBatchDateModel(String batch, String date,int time) {
		super();
		this.batch = batch;
		this.date = date;
		this.time=time;
	}
	public int getTime() {
		return time;
	}
	public void setTime(int time) {
		this.time = time;
	}
	public String getBatch() {
		return batch;
	}
	public void setBatch(String batch) {
		this.batch = batch;
	}
	public String getDate() {
		return date;
	}
	public void setDate(String date) {
		this.date = date;
	}
	
}
