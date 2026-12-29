<%@ page language="java" import="java.util.*" pageEncoding="UTF-8"%>
<%@page import="com.dao.CommonDAO"%>
<%@page import="com.util.Info"%>
<%@page import="com.model.Member"%>
<%@page import="org.apache.struts2.ServletActionContext"%>
<%@page import="com.model.Protype"%>
<%
String path = request.getContextPath();
String basePath = request.getScheme()+"://"+request.getServerName()+":"+request.getServerPort()+path+"/";
%>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8">
    <title>旅游网站</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="">
    <meta name="author" content="">
	
    <link id="callCss" rel="stylesheet" href="themes/bootshop/bootstrap.min.css" media="screen"/>
    <link href="themes/css/base.css" rel="stylesheet" media="screen"/>
	<link href="themes/css/bootstrap-responsive.min.css" rel="stylesheet"/>
	<link href="themes/css/font-awesome.css" rel="stylesheet" type="text/css">
	<link href="themes/js/google-code-prettify/prettify.css" rel="stylesheet"/>
    <link rel="shortcut icon" href="themes/images/ico/favicon.ico">
    <link rel="apple-touch-icon-precomposed" sizes="144x144" href="themes/images/ico/apple-touch-icon-144-precomposed.png">
    <link rel="apple-touch-icon-precomposed" sizes="114x114" href="themes/images/ico/apple-touch-icon-114-precomposed.png">
    <link rel="apple-touch-icon-precomposed" sizes="72x72" href="themes/images/ico/apple-touch-icon-72-precomposed.png">
    <link rel="apple-touch-icon-precomposed" href="themes/images/ico/apple-touch-icon-57-precomposed.png">
	<style type="text/css" id="enject"></style>
  </head>
<body>
<!-- Sidebar ================================================== -->
	<div id="sidebar" class="span3">
<%
CommonDAO dao = (CommonDAO)Info.getDao(request,"CommonDAO");
ArrayList<Protype> fprotypelist = (ArrayList<Protype>)dao.findByHql("from Protype where delstatus='0' and fatherid='0'"); 
Member membersession = (Member)session.getAttribute("member");

%>

		<ul id="sideManu" class="nav nav-tabs nav-stacked">
<%if(membersession!=null){ 
Member m = (Member)dao.findById(membersession.getId(),"Member");%>
			<li class="subMenu open"><a> 会员中心</a>
				<ul>
				<li><a href="myyjlist.jsp"><i class="icon-chevron-right"></i>我的游记</a></li>
				<li><a href="bwllist.jsp"><i class="icon-chevron-right"></i>旅游计划</a></li>
				<li><a href="myactivelist.jsp"><i class="icon-chevron-right"></i>我的出游活动</a></li>
				<li><a href="mybmlist.jsp"><i class="icon-chevron-right"></i>我报名的活动</a></li>
				<li><a href="memberinfo.jsp"><i class="icon-chevron-right"></i>个人信息</a></li>
				<li><a href="upass.jsp"><i class="icon-chevron-right"></i>修改密码</a></li>
				</ul>
			</li>
<%} %>
<%for(Protype fprotype:fprotypelist){ 
	ArrayList<Protype> sprotypelist = (ArrayList<Protype>)dao.findByHql("from Protype where delstatus='0' and fatherid='"+fprotype.getId()+"'"); 
%>
			<li class="subMenu"><a><%=fprotype.getTypename()%> </a>
			<ul style="display:block;">
<%for(Protype sprotype:sprotypelist){ %>
				<li><a href="sgoodslist.jsp?fid=<%=fprotype.getId() %>&sid=<%=sprotype.getId() %>"><i class="icon-chevron-right"></i><%=sprotype.getTypename() %></a></li>
<%} %>
			</ul>
			</li>
<%} %>
<!-- 
			<li><a href="products.html">HEALTH & BEAUTY [18]</a></li>
			<li><a href="products.html">SPORTS & LEISURE [58]</a></li>
			<li><a href="products.html">BOOKS & ENTERTAINMENTS [14]</a></li>
-->
		</ul>
		
		  
			  
	</div>
<!-- Sidebar end=============================================== -->
</body>
<script type="text/javascript">

</script>
</html>