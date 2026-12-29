package com.model;

/**
 * Hotelinfo entity. @author MyEclipse Persistence Tools
 */

public class Hotelinfo implements java.io.Serializable {

	// Fields

	private Integer id;
	private String hotelname;
	private String img;
	private String tel;
	private String addr;
	private String note;
	private String areaid;

	// Constructors

	/** default constructor */
	public Hotelinfo() {
	}

	/** full constructor */
	public Hotelinfo(String hotelname, String img, String tel, String addr,
			String note, String areaid) {
		this.hotelname = hotelname;
		this.img = img;
		this.tel = tel;
		this.addr = addr;
		this.note = note;
		this.areaid = areaid;
	}

	// Property accessors

	public Integer getId() {
		return this.id;
	}

	public void setId(Integer id) {
		this.id = id;
	}

	public String getHotelname() {
		return this.hotelname;
	}

	public void setHotelname(String hotelname) {
		this.hotelname = hotelname;
	}

	public String getImg() {
		return this.img;
	}

	public void setImg(String img) {
		this.img = img;
	}

	public String getTel() {
		return this.tel;
	}

	public void setTel(String tel) {
		this.tel = tel;
	}

	public String getAddr() {
		return this.addr;
	}

	public void setAddr(String addr) {
		this.addr = addr;
	}

	public String getNote() {
		return this.note;
	}

	public void setNote(String note) {
		this.note = note;
	}

	public String getAreaid() {
		return this.areaid;
	}

	public void setAreaid(String areaid) {
		this.areaid = areaid;
	}

}