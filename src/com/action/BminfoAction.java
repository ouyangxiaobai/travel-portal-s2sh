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
import com.model.Bminfo;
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
 * 报名功能
 * @author Administrator
 *
 */
public class BminfoAction extends ActionSupport
{
	private Integer id;
	private Integer aid;
	private Integer mid;
	private String returnid;
	String suc;
	String no;
	private int index=1;
	private CommonDAO commonDAO;

	
	

	//新增
	public String bmAdd() {
		Map session= ServletActionContext.getContext().getSession();
		Member member = (Member)session.get("member");
		Bminfo b = new Bminfo();
		b.setAid(aid);
		b.setMid(member.getId());
		commonDAO.save(b);
		returnid = aid.toString();
		suc="报名成功";
		return "success";
	}




	public Integer getId() {
		return id;
	}




	public void setId(Integer id) {
		this.id = id;
	}




	public Integer getAid() {
		return aid;
	}




	public void setAid(Integer aid) {
		this.aid = aid;
	}




	public Integer getMid() {
		return mid;
	}




	public void setMid(Integer mid) {
		this.mid = mid;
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




	public String getReturnid() {
		return returnid;
	}




	public void setReturnid(String returnid) {
		this.returnid = returnid;
	}
	
	
}
