package com.model;

/**
 * Pj entity. @author MyEclipse Persistence Tools
 */

public class Pj implements java.io.Serializable {

	// Fields

	private Integer id;
	private String yjid;
	private String memberid;
	private String note;
	private String savetime;

	// Constructors

	/** default constructor */
	public Pj() {
	}

	/** full constructor */
	public Pj(String yjid, String memberid, String note, String savetime) {
		this.yjid = yjid;
		this.memberid = memberid;
		this.note = note;
		this.savetime = savetime;
	}

	// Property accessors

	public Integer getId() {
		return this.id;
	}

	public void setId(Integer id) {
		this.id = id;
	}

	public String getYjid() {
		return this.yjid;
	}

	public void setYjid(String yjid) {
		this.yjid = yjid;
	}

	public String getMemberid() {
		return this.memberid;
	}

	public void setMemberid(String memberid) {
		this.memberid = memberid;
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

}