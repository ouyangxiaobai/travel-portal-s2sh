package com.model;

/**
 * Actives entity. @author MyEclipse Persistence Tools
 */

public class Actives implements java.io.Serializable {

	// Fields

	private Integer id;
	private String title;
	private String jdid;
	private String rq;
	private String note;
	private String mid;
	private String delstatus;
	private String savetime;

	// Constructors

	/** default constructor */
	public Actives() {
	}

	/** full constructor */
	public Actives(String title, String jdid, String rq, String note,
			String mid, String delstatus, String savetime) {
		this.title = title;
		this.jdid = jdid;
		this.rq = rq;
		this.note = note;
		this.mid = mid;
		this.delstatus = delstatus;
		this.savetime = savetime;
	}

	// Property accessors

	public Integer getId() {
		return this.id;
	}

	public void setId(Integer id) {
		this.id = id;
	}

	public String getTitle() {
		return this.title;
	}

	public void setTitle(String title) {
		this.title = title;
	}

	public String getJdid() {
		return this.jdid;
	}

	public void setJdid(String jdid) {
		this.jdid = jdid;
	}

	public String getRq() {
		return this.rq;
	}

	public void setRq(String rq) {
		this.rq = rq;
	}

	public String getNote() {
		return this.note;
	}

	public void setNote(String note) {
		this.note = note;
	}

	public String getMid() {
		return this.mid;
	}

	public void setMid(String mid) {
		this.mid = mid;
	}

	public String getDelstatus() {
		return this.delstatus;
	}

	public void setDelstatus(String delstatus) {
		this.delstatus = delstatus;
	}

	public String getSavetime() {
		return this.savetime;
	}

	public void setSavetime(String savetime) {
		this.savetime = savetime;
	}

}