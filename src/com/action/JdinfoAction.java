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
import com.opensymphony.xwork2.ActionSupport;
import com.util.Info;
import com.util.MD5;
import com.util.Pagination;

/**
 * 景点信息管理功能
 * @author Administrator
 *
 */
public class JdinfoAction extends ActionSupport
{
	private Integer id;
	private String jdname;
	private String img;
	private String fid;
	private String sid;
	private String tag;
	private String ts;
	private String note;
	private String delstatus;
	String suc;
	String no;
	private int index=1;
	private CommonDAO commonDAO;

	
	

	//新增
	public String jdinfoAdd() {
		Jdinfo jd = new Jdinfo();
		jd.setJdname(jdname);
		jd.setFid(fid);
		jd.setSid(sid);
		jd.setImg(img);
		jd.setTag(tag);
		jd.setTs(ts);
		jd.setNote(note);
		jd.setDelstatus("0");
		commonDAO.save(jd);
		suc="";
		return "success";
	}
	
	//修改
	public String jdinfoEdit() {
		Jdinfo jd =(Jdinfo)commonDAO.findById(id, "Jdinfo");
		jd.setJdname(jdname);
		jd.setFid(fid);
		jd.setSid(sid);
		jd.setImg(img);
		jd.setTag(tag);
		jd.setTs(ts);
		jd.setNote(note);
		commonDAO.update(jd);
		suc="";
		return "success";
	}
	

	
	
	
	public Integer getId() {
		return id;
	}

	public void setId(Integer id) {
		this.id = id;
	}

	public String getJdname() {
		return jdname;
	}

	public void setJdname(String jdname) {
		this.jdname = jdname;
	}

	public String getImg() {
		return img;
	}

	public void setImg(String img) {
		this.img = img;
	}

	public String getFid() {
		return fid;
	}

	public void setFid(String fid) {
		this.fid = fid;
	}

	public String getSid() {
		return sid;
	}

	public void setSid(String sid) {
		this.sid = sid;
	}

	public String getTag() {
		return tag;
	}

	public void setTag(String tag) {
		this.tag = tag;
	}

	public String getTs() {
		return ts;
	}

	public void setTs(String ts) {
		this.ts = ts;
	}

	public String getNote() {
		return note;
	}

	public void setNote(String note) {
		this.note = note;
	}

	public String getDelstatus() {
		return delstatus;
	}

	public void setDelstatus(String delstatus) {
		this.delstatus = delstatus;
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
