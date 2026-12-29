package com.action;

import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.struts2.ServletActionContext;

import com.dao.CommonDAO;
import com.model.Hotelinfo;
import com.model.Imgadv;
import com.model.Member;
import com.model.News;
import com.model.Protype;
import com.model.Sysuser;
import com.opensymphony.xwork2.ActionSupport;
import com.util.Info;
import com.util.MD5;
import com.util.Pagination;

/**
 * 酒店信息功能
 * @author Administrator
 *
 */
public class HotelinfoAction extends ActionSupport
{
	private Integer id;
	private String hotelname;
	private String img;
	private String tel;
	private String addr;
	private String note;
	private String areaid;
	String suc;
	String no;
	private int index=1;
	private CommonDAO commonDAO;
	
	
	//新增
	public String hotelAdd(){
		Hotelinfo h = new Hotelinfo();
		h.setHotelname(hotelname);
		h.setImg(img);
		h.setTel(tel);
		h.setAddr(addr);
		h.setNote(note);
		h.setAreaid(areaid);
		commonDAO.save(h);
		suc="";
		return "success";
	}
	//编辑
	public String hotelEdit(){
		Hotelinfo h = (Hotelinfo)commonDAO.findById(id, "Hotelinfo");
		h.setHotelname(hotelname);
		h.setImg(img);
		h.setTel(tel);
		h.setAddr(addr);
		h.setNote(note);
		h.setAreaid(areaid);
		commonDAO.update(h);
		suc="";
		return "success";
	}
	
	//编辑新闻
	public String newsDel(){
		News news = (News)commonDAO.findById(id, "News");
		commonDAO.delete(news);
		suc="";
		return "success";
	}
	public Integer getId() {
		return id;
	}
	public void setId(Integer id) {
		this.id = id;
	}
	public String getHotelname() {
		return hotelname;
	}
	public void setHotelname(String hotelname) {
		this.hotelname = hotelname;
	}
	public String getImg() {
		return img;
	}
	public void setImg(String img) {
		this.img = img;
	}
	public String getTel() {
		return tel;
	}
	public void setTel(String tel) {
		this.tel = tel;
	}
	public String getAddr() {
		return addr;
	}
	public void setAddr(String addr) {
		this.addr = addr;
	}
	public String getNote() {
		return note;
	}
	public void setNote(String note) {
		this.note = note;
	}
	public String getAreaid() {
		return areaid;
	}
	public void setAreaid(String areaid) {
		this.areaid = areaid;
	}
	public String getSuc() {
		return suc;
	}
	public void setSuc(String suc) {
		this.suc = suc;
	}
	public String getNo() {
		return no;
	}
	public void setNo(String no) {
		this.no = no;
	}
	public int getIndex() {
		return index;
	}
	public void setIndex(int index) {
		this.index = index;
	}
	public CommonDAO getCommonDAO() {
		return commonDAO;
	}
	public void setCommonDAO(CommonDAO commonDAO) {
		this.commonDAO = commonDAO;
	}
	
	
}
