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
import com.model.Imgadv;
import com.model.Jdinfo;
import com.model.Member;
import com.model.Sysuser;
import com.model.Yjinfo;
import com.opensymphony.xwork2.ActionSupport;
import com.util.Info;
import com.util.MD5;
import com.util.Pagination;

/**
 * 游记信息管理功能
 * @author Administrator
 *
 */
public class YjinfoAction extends ActionSupport
{
	private Integer id;
	private String title;
	private String img;
	private String jdid;
	private String note;
	private String savetime;
	private String mid;
	private String shstatus;
	String suc;
	String no;
	private int index=1;
	private CommonDAO commonDAO;

	
	

	//新增
	public String yjinfoAdd() {
		Map session= ServletActionContext.getContext().getSession();
		Member member = (Member)session.get("member");
		Yjinfo yj = new Yjinfo();
		yj.setTitle(title);
		yj.setImg(img);
		yj.setJdid(jdid);
		yj.setNote(note);
		yj.setSavetime(Info.getDateStr());
		yj.setMid(member.getId().toString());
		yj.setShstatus("待审核");
		commonDAO.save(yj);
		suc="";
		return "success";
	}
	
	//修改
	public String yjinfoEdit() {
		Yjinfo yj =(Yjinfo)commonDAO.findById(id, "Yjinfo");
		yj.setTitle(title);
		yj.setImg(img);
		yj.setJdid(jdid);
		yj.setNote(note);
		commonDAO.update(yj);
		suc="";
		return "success";
	}
	
	//修改
	public String yjinfoEdit1() {
		Yjinfo yj =(Yjinfo)commonDAO.findById(id, "Yjinfo");
		yj.setTitle(title);
		yj.setImg(img);
		yj.setJdid(jdid);
		yj.setNote(note);
		commonDAO.update(yj);
		suc="";
		return "success";
	}

	public Integer getId() {
		return id;
	}

	public void setId(Integer id) {
		this.id = id;
	}

	public String getTitle() {
		return title;
	}

	public void setTitle(String title) {
		this.title = title;
	}

	public String getImg() {
		return img;
	}

	public void setImg(String img) {
		this.img = img;
	}

	public String getJdid() {
		return jdid;
	}

	public void setJdid(String jdid) {
		this.jdid = jdid;
	}

	public String getNote() {
		return note;
	}

	public void setNote(String note) {
		this.note = note;
	}

	public String getSavetime() {
		return savetime;
	}

	public void setSavetime(String savetime) {
		this.savetime = savetime;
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

	public String getMid() {
		return mid;
	}

	public void setMid(String mid) {
		this.mid = mid;
	}

	public String getShstatus() {
		return shstatus;
	}

	public void setShstatus(String shstatus) {
		this.shstatus = shstatus;
	}
	

	
	
	
	
	
	
}
