package com.model;

/**
 * Jdinfo entity. @author MyEclipse Persistence Tools
 */

public class Jdinfo implements java.io.Serializable {

	// Fields

	private Integer id;
	private String jdname;
	private String img;
	private String fid;
	private String sid;
	private String tag;
	private String ts;
	private String note;
	private String delstatus;

	// Constructors

	/** default constructor */
	public Jdinfo() {
	}

	/** full constructor */
	public Jdinfo(String jdname, String img, String fid, String sid,
			String tag, String ts, String note, String delstatus) {
		this.jdname = jdname;
		this.img = img;
		this.fid = fid;
		this.sid = sid;
		this.tag = tag;
		this.ts = ts;
		this.note = note;
		this.delstatus = delstatus;
	}

	// Property accessors

	public Integer getId() {
		return this.id;
	}

	public void setId(Integer id) {
		this.id = id;
	}

	public String getJdname() {
		return this.jdname;
	}

	public void setJdname(String jdname) {
		this.jdname = jdname;
	}

	public String getImg() {
		return this.img;
	}

	public void setImg(String img) {
		this.img = img;
	}

	public String getFid() {
		return this.fid;
	}

	public void setFid(String fid) {
		this.fid = fid;
	}

	public String getSid() {
		return this.sid;
	}

	public void setSid(String sid) {
		this.sid = sid;
	}

	public String getTag() {
		return this.tag;
	}

	public void setTag(String tag) {
		this.tag = tag;
	}

	public String getTs() {
		return this.ts;
	}

	public void setTs(String ts) {
		this.ts = ts;
	}

	public String getNote() {
		return this.note;
	}

	public void setNote(String note) {
		this.note = note;
	}

	public String getDelstatus() {
		return this.delstatus;
	}

	public void setDelstatus(String delstatus) {
		this.delstatus = delstatus;
	}

}