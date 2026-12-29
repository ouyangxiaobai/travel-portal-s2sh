package com.model;

/**
 * Yjinfo entity. @author MyEclipse Persistence Tools
 */

public class Yjinfo implements java.io.Serializable {

	// Fields

	private Integer id;
	private String title;
	private String img;
	private String jdid;
	private String note;
	private String savetime;
	private String mid;
	private String shstatus;

	// Constructors

	/** default constructor */
	public Yjinfo() {
	}

	/** full constructor */
	public Yjinfo(String title, String img, String jdid, String note,
			String savetime, String mid, String shstatus) {
		this.title = title;
		this.img = img;
		this.jdid = jdid;
		this.note = note;
		this.savetime = savetime;
		this.mid = mid;
		this.shstatus = shstatus;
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

	public String getImg() {
		return this.img;
	}

	public void setImg(String img) {
		this.img = img;
	}

	public String getJdid() {
		return this.jdid;
	}

	public void setJdid(String jdid) {
		this.jdid = jdid;
	}

	public String getNote() {
		return this.note;
	}

	public void setNote(String note) {
		this.note = note;
	}

	public String getSavetime() {
		return this.savetime;
	}

	public void setSavetime(String savetime) {
		this.savetime = savetime;
	}

	public String getMid() {
		return this.mid;
	}

	public void setMid(String mid) {
		this.mid = mid;
	}

	public String getShstatus() {
		return this.shstatus;
	}

	public void setShstatus(String shstatus) {
		this.shstatus = shstatus;
	}

}