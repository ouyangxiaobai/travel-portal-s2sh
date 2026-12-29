<%@ page language="java" import="java.util.*" pageEncoding="UTF-8"%>
<%@page import="com.dao.CommonDAO"%>
<%@page import="com.util.Info"%>
<%@page import="com.model.Member"%>
<%@page import="com.model.Chat"%>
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
Member member = (Member)session.getAttribute("member");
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
		<li class="active"> 在线留言</li>
    </ul>
	<h3> 在线留言</h3>	
	<hr class="soft"/>
			
			
<% 
ArrayList<Chat> list = (ArrayList<Chat>)dao.findByHql("FROM  Chat where 1=1 order by id desc ");
for(Chat chat:list){
	System.out.println("chat.getMemberid()："+chat.getMemberid());	
	Member chatmember = (Member)dao.findById(chat.getMemberid(),"Member");
	System.out.println("留言chatmember:"+chatmember);

	if(chatmember !=null){
%>			
				<div class="row">	  
					<div class="span2" >
						<img src="<%=path %>/upfile/<%=chatmember.getFilename() %>" alt="" style="width: 60px;height: 60px; border-radius:30px 30px;"/>&nbsp;&nbsp;<%=chatmember.getRealname() %>
					</div>
					<div class="span4" style='border:0px solid red;width: 90%;border-bottom: 0px;'>
						<p style="margin-left: 50px;"><%=chat.getContent() %></p>
						<%if(!chat.getHfcontent().equals("")){ %>
						<p style="margin-left: 50px;">[<%=chat.getHfsavetime() %>]回复:<%=chat.getHfcontent() %></p>
						<%} %>
					</div>
					<div class="span4" style='border:0px solid red;width: 90%;text-align: right;'>
						<a class="" href="javascript:void(0)">发布时间:<%=chat.getSavetime() %></a>
					</div>
			</div>
			<hr class="soft"/>
<%}} %>			
			
		<br class="clr">
		
	
	<div>
		<form action="chatAdd.action" method="post">
		  <div class="control-group">
              <textarea rows="3" id="textarea" name="content" class="input-xlarge" placeholder="留言内容" required oninvalid="setCustomValidity('留言内容不能为空')" oninput="setCustomValidity('');"></textarea>
          </div>
          <input class="btn  btn-success" type="submit" value="提交" />
		</form>
		</div>
		
	
</div>
</div></div>
</div>
<!-- MainBody End ============================= -->
<!-- Footer ================================================================== -->
<jsp:include page="foot.jsp"></jsp:include>
</body>
<script type="text/javascript">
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
</html>