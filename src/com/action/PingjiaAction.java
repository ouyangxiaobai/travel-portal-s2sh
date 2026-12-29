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
import com.model.Member;
import com.model.News;
import com.model.Pingjia;
import com.model.Protype;
import com.model.Sysuser;
import com.opensymphony.xwork2.ActionSupport;
import com.util.Info;
import com.util.MD5;
import com.util.Pagination;

/**
 * 会员信息功能
 * @author Administrator
 *
 */
public class PingjiaAction extends ActionSupport
{
	private Integer id;
	private String jdid;
	private String memberid;
	private String content;
	private String savetime;
	private Integer score;
	String suc;
	String error;
	String no;
	private int index=1;
	private CommonDAO commonDAO;
	
	
	
	public Integer getId() {
		return id;
	}
	public void setId(Integer id) {
		this.id = id;
	}
	
	public String getJdid() {
		return jdid;
	}
	public void setJdid(String jdid) {
		this.jdid = jdid;
	}
	public String getMemberid() {
		return memberid;
	}
	public void setMemberid(String memberid) {
		this.memberid = memberid;
	}
	public String getContent() {
		return content;
	}
	public void setContent(String content) {
		this.content = content;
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
	
	public Integer getScore() {
		return score;
	}
	public void setScore(Integer score) {
		this.score = score;
	}
	public String getError() {
		return error;
	}
	public void setError(String error) {
		this.error = error;
	}
	//新增评价
	public String pingjiaAdd(){
		HttpServletRequest request = ServletActionContext.getRequest();
		Member member = (Member)request.getSession().getAttribute("member");
		if(member!=null){
		Pingjia pingjia = new Pingjia();
		pingjia.setContent(content);
		pingjia.setMemberid(member.getId().toString());
		pingjia.setSavetime(Info.getDateStr());
		pingjia.setJdid(jdid);
		pingjia.setScore(score);
		commonDAO.save(pingjia);
		jdid=jdid;
		suc="评价成功";
		}else{
			no="请先登录";
		}
		return "success";
	}
	
	//删除评论
	public String pingjiaDel(){
		Pingjia pingjia = (Pingjia)commonDAO.findById(id, "Pingjia");
		commonDAO.delete(pingjia);
		return "success";
	}
}
