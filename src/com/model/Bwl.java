package com.model;

/**
 * Bwl entity. @author MyEclipse Persistence Tools
 */

public class Bwl implements java.io.Serializable {

	// Fields

	private Integer id;
	private String mid;
	private String addr;
	private String rq;
	private String note;

	// Constructors

	/** default constructor */
	public Bwl() {
	}

	/** full constructor */
	public Bwl(String mid, String addr, String rq, String note) {
		this.mid = mid;
		this.addr = addr;
		this.rq = rq;
		this.note = note;
	}

	// Property accessors

	public Integer getId() {
		return this.id;
	}

	public void setId(Integer id) {
		this.id = id;
	}

	public String getMid() {
		return this.mid;
	}

	public void setMid(String mid) {
		this.mid = mid;
	}

	public String getAddr() {
		return this.addr;
	}

	public void setAddr(String addr) {
		this.addr = addr;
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

}