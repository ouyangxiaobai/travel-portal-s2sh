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
import com.model.Bwl;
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
 * 备忘录管理功能
 * @author Administrator
 *
 */
public class BwlAction extends ActionSupport
{
	private Integer id;
	private String mid;
	private String addr;
	private String rq;
	private String note;
	String suc;
	String no;
	private int index=1;
	private CommonDAO commonDAO;

	
	

	//新增
	public String bwlAdd() {
		Map session= ServletActionContext.getContext().getSession();
		Member member = (Member)session.get("member");
		Bwl bwl = new Bwl();
		bwl.setAddr(addr);
		bwl.setRq(rq);
		bwl.setNote(note==null?"":note);
		bwl.setMid(member.getId().toString());
		commonDAO.save(bwl);
		suc="";
		return "success";
	}
	
	//修改
	public String bwlEdit() {
		Bwl bwl =(Bwl)commonDAO.findById(id, "Bwl");
		bwl.setAddr(addr);
		bwl.setRq(rq);
		bwl.setNote(note==null?"":note);
		commonDAO.update(bwl);
		suc="";
		return "success";
	}

	public Integer getId() {
		return id;
	}

	public void setId(Integer id) {
		this.id = id;
	}

	public String getMid() {
		return mid;
	}

	public void setMid(String mid) {
		this.mid = mid;
	}

	public String getAddr() {
		return addr;
	}

	public void setAddr(String addr) {
		this.addr = addr;
	}

	public String getRq() {
		return rq;
	}

	public void setRq(String rq) {
		this.rq = rq;
	}

	public String getNote() {
		return note;
	}

	public void setNote(String note) {
		this.note = note;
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
