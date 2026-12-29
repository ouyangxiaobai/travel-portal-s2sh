package com.model;

/**
 * Bminfo entity. @author MyEclipse Persistence Tools
 */

public class Bminfo implements java.io.Serializable {

	// Fields

	private Integer id;
	private Integer aid;
	private Integer mid;

	// Constructors

	/** default constructor */
	public Bminfo() {
	}

	/** full constructor */
	public Bminfo(Integer aid, Integer mid) {
		this.aid = aid;
		this.mid = mid;
	}

	// Property accessors

	public Integer getId() {
		return this.id;
	}

	public void setId(Integer id) {
		this.id = id;
	}

	public Integer getAid() {
		return this.aid;
	}

	public void setAid(Integer aid) {
		this.aid = aid;
	}

	public Integer getMid() {
		return this.mid;
	}

	public void setMid(Integer mid) {
		this.mid = mid;
	}

}