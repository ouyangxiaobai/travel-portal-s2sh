<%@ page language="java" import="java.util.*" pageEncoding="UTF-8"%>
<%
String path = request.getContextPath();
String basePath = request.getScheme()+"://"+request.getServerName()+":"+request.getServerPort()+path+"/";
%>
<%@page import="com.dao.CommonDAO"%>
<%@page import="com.util.Info"%>
<%@page import="com.model.Member"%>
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
		<link id="callCss" rel="stylesheet"
			href="themes/bootshop/bootstrap.min.css" media="screen" />
		<link href="themes/css/base.css" rel="stylesheet" media="screen" />
		<!-- Bootstrap style responsive -->
		<link href="themes/css/bootstrap-responsive.min.css" rel="stylesheet" />
		<link href="themes/css/font-awesome.css" rel="stylesheet"
			type="text/css">
		<!-- Google-code-prettify -->
		<link href="themes/js/google-code-prettify/prettify.css"
			rel="stylesheet" />
		<!-- fav and touch icons -->
		<link rel="shortcut icon" href="themes/images/ico/favicon.ico">
		<link rel="apple-touch-icon-precomposed" sizes="144x144"
			href="themes/images/ico/apple-touch-icon-144-precomposed.png">
		<link rel="apple-touch-icon-precomposed" sizes="114x114"
			href="themes/images/ico/apple-touch-icon-114-precomposed.png">
		<link rel="apple-touch-icon-precomposed" sizes="72x72"
			href="themes/images/ico/apple-touch-icon-72-precomposed.png">
		<link rel="apple-touch-icon-precomposed"
			href="themes/images/ico/apple-touch-icon-57-precomposed.png">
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
      <form action="forgetpwd.action" method="post" name="f1" id="f1">
		<div id="mainBody">
			<div class="container">
				<div class="row">
					<!-- Sidebar ================================================== -->
					<jsp:include page="left.jsp"></jsp:include>
					<!-- Sidebar end=============================================== -->
					<div class="span9">
						<ul class="breadcrumb">
							<li>
								<a href="index.jsp">Home</a>
								<span class="divider">/</span>
							</li>
							<li class="active">
								忘记密码
							</li>
						</ul>

						<div class="page-header">
							<h4>
								忘记密码
							</h4>
						</div>
						
						<div class="page-header">
							<h6>
								请完成以下信息
							</h6>
						</div>
						<div class="tab-pane active" id="one">
									<div class="row-fluid">
										<div class="span12">
											<table  cellpadding="0" cellspacing="0" style="border-top: 0px;">
												<tr>
													<td><input type="text" name="username" id="username" onblur="checkusername()"  placeholder="用户名" required oninvalid="setCustomValidity('用户名不能为空')" oninput="setCustomValidity('');" /></td>
												</tr>
												<tr>
													<td><input type="text" name="email" id="email"  placeholder="注册时的邮箱" required oninvalid="setCustomValidity('邮箱不能为空')" oninput="setCustomValidity('');"/></td>
												</tr>
												<tr>
													<td><input class="btn  btn-success" type="submit" value="提交" /></td>
												</tr>
											</table>
										</div>
									</div>
								</div>
					</div>
				</div>
			</div>
		</div>
	</form>
		<!-- MainBody End ============================= -->
		<!-- Footer ================================================================== -->
		<jsp:include page="foot.jsp"></jsp:include>
	</body>
	<script type="text/javascript">
	function checkusername(){  
	 var username=f1.username.value;
	 $.ajax({  
	        type: "POST",      
	         url: "usernamecheck.action", //servlet的名字     
	          data: "username="+username, 
	         success: function(data){ 
	    if(data==0){ 
	    	alert("用户名不存在"); 
	    	f1.username.value = "";
	    }
	 }     
	});     
	}
	
	
function checkupass(){
	if($("#newupass").val()!=$("#rnewupass").val()){
	layer.msg("确认密码输入有误");
	$("#rnewupass").val("");
	}
}

<%
String no = (String)request.getAttribute("no");
String suc = (String)request.getAttribute("suc");
if(no!=null){
%>
layer.msg('<%=no%>');
<%}%>
<%
if(suc!=null){
%>
layer.msg('<%=suc%>');
<%}%>
	</script>
</html>