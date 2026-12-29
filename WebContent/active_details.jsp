<%@ page language="java" import="java.util.*" pageEncoding="UTF-8"%>
<%@page import="com.dao.CommonDAO"%>
<%@page import="com.util.Info"%>
<%@page import="com.model.Protype"%>
<%@page import="com.model.Member"%>
<%@page import="com.model.Pingjia"%>
<%@page import="com.model.Jdinfo"%>
<%@page import="com.util.PageManager"%>
<%@page import="com.model.Yjinfo"%>
<%@page import="com.model.Pj"%>
<%@page import="com.model.Actives"%>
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
<!--Less styles -->
   <!-- Other Less css file //different less files has different color scheam
	<link rel="stylesheet/less" type="text/css" href="themes/less/simplex.less">
	<link rel="stylesheet/less" type="text/css" href="themes/less/classified.less">
	<link rel="stylesheet/less" type="text/css" href="themes/less/amelia.less">  MOVE DOWN TO activate
	-->
	<!--<link rel="stylesheet/less" type="text/css" href="themes/less/bootshop.less">
	<script src="themes/js/less.js" type="text/javascript"></script> -->
	
<!-- Bootstrap style --> 
    <link id="callCss" rel="stylesheet" href="themes/bootshop/bootstrap.min.css" media="screen"/>
    <link href="themes/css/base.css" rel="stylesheet" media="screen"/>
<!-- Bootstrap style responsive -->	 
	<link href="themes/css/bootstrap-responsive.min.css" rel="stylesheet"/>
	<link href="themes/css/font-awesome.css" rel="stylesheet" type="text/css">
<!-- Google-code-prettify -->	
	<link href="themes/js/google-code-prettify/prettify.css" rel="stylesheet"/>
<!-- fav and touch icons -->
    <link rel="shortcut icon" href="themes/images/ico/favicon.ico">
    <link rel="apple-touch-icon-precomposed" sizes="144x144" href="themes/images/ico/apple-touch-icon-144-precomposed.png">
    <link rel="apple-touch-icon-precomposed" sizes="114x114" href="themes/images/ico/apple-touch-icon-114-precomposed.png">
    <link rel="apple-touch-icon-precomposed" sizes="72x72" href="themes/images/ico/apple-touch-icon-72-precomposed.png">
    <link rel="apple-touch-icon-precomposed" href="themes/images/ico/apple-touch-icon-57-precomposed.png">
	<style type="text/css" id="enject"></style>
	<script type="text/javascript" src="<%=path %>/layer/jquery-2.0.3.min.js"></script>
	<script type="text/javascript" src="<%=path %>/layer/layer.js"></script>
  </head>
<body>
<%
CommonDAO dao = (CommonDAO)Info.getDao(request,"CommonDAO");
String aid = request.getParameter("aid");
if(aid==null){
	aid = (String)request.getAttribute("returnid");
}
Actives a = (Actives)dao.findById(aid,"Actives");
Jdinfo jd = (Jdinfo)dao.findById(a.getJdid(),"Jdinfo");
Member member = (Member)session.getAttribute("member");
Member mb = (Member)dao.findById(a.getMid(),"Member");
 %>
<jsp:include page="top.jsp"></jsp:include>
<!-- Header End====================================================================== -->
<div id="mainBody">
	<div class="container">
	<div class="row">
<!-- Sidebar ================================================== -->
<jsp:include page="left.jsp"></jsp:include>
<!-- Sidebar end=============================================== -->
	<div class="span9">
    <ul class="breadcrumb">
    <li><a href="index.jsp">Home</a> <span class="divider">/</span></li>
    <li class="active">活动详情</li>
    </ul>	
    <div id="hintdiv" style="display:none">
    <ul id="hintul" class="breadcrumb">
    <li> </li>
    </ul>
    </div>
	<div class="row">	  
			<div id="gallery" class="span3">
            
            <div style="width: 100%;height: 10px;"></div>
			
			  
		
			</div>
			<div class="span9">
				<h3><%=a.getTitle() %> &nbsp;&nbsp;&nbsp;&nbsp;
				
				<%
				if(member!=null){
				
				ArrayList cklist = (ArrayList)dao.findByHql("from Bminfo where aid='"+a.getId()+"' and mid='"+member.getId()+"'"); 
				if(cklist.size()==0){%>
				<input class="btn btn-large btn-success" onclick="javascript:bm(<%=a.getId() %>)" type="button" value="报名" />
				<%}else{%>
				<input class="btn btn-large btn-success" type="button" value="你已报名该活动" />
				<%}} %>
				</h3>
				<hr class="soft"/>
				  
					
					
					景点:<a href="jd_details.jsp?jdid=<%=jd.getId() %>"><%=jd.getJdname() %></a>
					<%=mb.getRealname()%>/<%=a.getSavetime() %><br/>
					出行日期：<%=a.getRq() %>
					
				  
				
				<br class="clr"/>
			<a href="#" name="detail"></a>
			<hr class="soft"/>
			</div>
			
			<div class="span9">
            <ul id="productDetail" class="nav nav-tabs">
              <li class="active"><a href="#home" data-toggle="tab">活动详情</a></li>
            </ul>
            <div id="myTabContent" class="tab-content">
              <div class="tab-pane fade active in" id="home">
			  
				
				
				<h5>详情</h5>
				<p>
				<%=a.getNote() %>
				</p>

              </div>
		
		</div>
          </div>

	</div>
</div>
</div> </div>
</div>
<!-- MainBody End ============================= -->
<!-- Footer ================================================================== -->
<jsp:include page="foot.jsp"></jsp:include>
<script type="text/javascript">
  function bm(aid){
  	location.href="bmAdd.action?aid="+aid;
  }



  <%
  String no = (String)request.getAttribute("no");
  String suc = (String)request.getAttribute("suc");
  String error = (String)request.getAttribute("error");
  if(no!=null){
  %>
  layer.msg('<%=no%>');
  <%}%>
  <%
  if(suc!=null){
  %>
  layer.msg('<%=suc%>');
  <%}%>
  <%
  if(error!=null){
  %>
  layer.msg('<%=error%>');
  <%}%>
</script>
</body>
</html>