package com.model;

/**
 * Pingjia entity. @author MyEclipse Persistence Tools
 */

public class Pingjia implements java.io.Serializable {

	// Fields

	private Integer id;
	private String memberid;
	private String jdid;
	private String content;
	private String savetime;
	private Integer score;

	// Constructors

	/** default constructor */
	public Pingjia() {
	}

	/** full constructor */
	public Pingjia(String memberid, String jdid, String content,
			String savetime, Integer score) {
		this.memberid = memberid;
		this.jdid = jdid;
		this.content = content;
		this.savetime = savetime;
		this.score = score;
	}

	// Property accessors

	public Integer getId() {
		return this.id;
	}

	public void setId(Integer id) {
		this.id = id;
	}

	public String getMemberid() {
		return this.memberid;
	}

	public void setMemberid(String memberid) {
		this.memberid = memberid;
	}

	public String getJdid() {
		return this.jdid;
	}

	public void setJdid(String jdid) {
		this.jdid = jdid;
	}

	public String getContent() {
		return this.content;
	}

	public void setContent(String content) {
		this.content = content;
	}

	public String getSavetime() {
		return this.savetime;
	}

	public void setSavetime(String savetime) {
		this.savetime = savetime;
	}

	public Integer getScore() {
		return this.score;
	}

	public void setScore(Integer score) {
		this.score = score;
	}

}