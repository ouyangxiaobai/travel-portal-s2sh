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
import com.model.Actives;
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
 * 出行活动管理功能
 * @author Administrator
 *
 */
public class ActivesAction extends ActionSupport
{
	private Integer id;
	private String title;
	private String jdid;
	private String rq;
	private String note;
	private String mid;
	private String delstatus;
	private String savetime;
	String suc;
	String no;
	private int index=1;
	private CommonDAO commonDAO;

	
	

	//新增
	public String activeAdd() {
		Map session= ServletActionContext.getContext().getSession();
		Member member = (Member)session.get("member");
		Actives a = new Actives();
		a.setTitle(title);
		a.setJdid(jdid);
		a.setRq(rq);
		a.setNote(note);
		a.setMid(member.getId().toString());
		a.setDelstatus("0");
		a.setSavetime(Info.getDateStr());
		commonDAO.save(a);
		suc="";
		return "success";
	}
	
	//修改
	public String activeEdit() {
		Actives a =(Actives)commonDAO.findById(id, "Actives");
		a.setTitle(title);
		a.setJdid(jdid);
		a.setRq(rq);
		a.setNote(note);
		commonDAO.update(a);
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

	public String getJdid() {
		return jdid;
	}

	public void setJdid(String jdid) {
		this.jdid = jdid;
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

	public String getDelstatus() {
		return delstatus;
	}

	public void setDelstatus(String delstatus) {
		this.delstatus = delstatus;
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

	
	
}
