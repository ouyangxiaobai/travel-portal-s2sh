<%@ page language="java" import="java.util.*" pageEncoding="UTF-8"%>
<%
String path = request.getContextPath();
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
    <script type="text/javascript" src="<%=path %>/js/jquery.js"></script>
    <script type="text/javascript" src="<%=path %>/js/My97DatePicker/WdatePicker.js"></script>
    <script type="text/javascript" src="<%=path %>/admin/js/popup.js"></script>
    <script type="text/javascript" src="<%=path %>/layer/layer.js"></script>
  </head>
<body>
<jsp:include page="top.jsp"></jsp:include>
<div id="mainBody">
	<div class="container">
	<div class="row">
<!-- Sidebar ================================================== -->
	<jsp:include page="left.jsp"></jsp:include>
<!-- Sidebar end=============================================== -->
<div class="span9">
    <ul class="breadcrumb">
		<li><a href="index.jsp">Home</a> <span class="divider">/</span></li>
		<li class="active">注册</li>
    </ul>
	<h3> 填写注册信息</h3>	
	<div class="well">
	<!--
	<div class="alert alert-info fade in">
		<button type="button" class="close" data-dismiss="alert">×</button>
		<strong>Lorem Ipsum is simply dummy</strong> text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s
	 </div>
	<div class="alert fade in">
		<button type="button" class="close" data-dismiss="alert">×</button>
		<strong>Lorem Ipsum is simply dummy</strong> text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s
	 </div>
	 <div class="alert alert-block alert-error fade in">
		<button type="button" class="close" data-dismiss="alert">×</button>
		<strong>Lorem Ipsum is simply</strong> dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s
	 </div> -->
	<form class="form-horizontal" name="f1" action="regMember.action" method="post">
	
	<div class="alert alert-block alert-error fade in" id="divinfo" style="display: none;">
		<button type="button" onclick="changestatus()" class="close" >×</button>
		<div id="erroinfo"></div>
	 </div>	
	 
	    <div class="control-group">
			<label class="control-label" for="inputFname1">头像 <sup>*</sup></label>
			<div class="controls">
			  <input name='filename' type='text' class="form-control" required  style="width: 200px;" id='url'/>&nbsp;<input type='button' value='上传'  class="layui-input" onClick="up('url')" style="width: 60px;height: 37px;"/>
			</div>
		 </div>
		<div class="control-group">
			<label class="control-label" for="inputFname1">用户名 <sup>*</sup></label>
			<div class="controls">
			  <input type="text" id="inputFname1" name="username" placeholder="用户名" onblur="checkusername()" required>
			</div>
		 </div>
		 <div class="control-group">
		<label class="control-label" for="inputPassword1">密码 <sup>*</sup></label>
		<div class="controls">
		  <input type="password" id="userpassword"  name="userpassword" placeholder="密码" required>
		</div>
	  </div>
	  <div class="control-group">
		<label class="control-label" for="inputPassword1">确认密码 <sup>*</sup></label>
		<div class="controls">
		  <input type="password" id="okpassword" name="okpassword" placeholder="确认密码" onblur="checkpassword()" required>
		</div>
	  </div>	
		 <div class="control-group">
			<label class="control-label" for="inputLnam">真实姓名 <sup>*</sup></label>
			<div class="controls">
			  <input type="text" id="inputLnam" name="realname" placeholder="真实姓名" required>
			</div>
		 </div>
		 <div class="control-group">
			<label class="control-label" for="inputLnam">性别 <sup>*</sup></label>
			<div class="controls">
			   <select name="sex" >
			     <option value="男" selected="selected">男</option>
			     <option value="女">女</option>
			   </select>
			</div>
		 </div>
		<div class="control-group">
		<label class="control-label" for="input_email">Email <sup>*</sup></label>
		<div class="controls">
		  <input type="email" id="input_email" name="email" placeholder="Email" required>
		</div>
	  </div>	  
		<div class="control-group">
		<label class="control-label">出生年月 <sup>*</sup></label>
		<div class="controls">
		  <input type="text" id="input_email" name="brithtime" placeholder="出生年月" onclick="WdatePicker()" required >
		</div>
	  </div>
	  <div class="control-group">
		<label class="control-label">电话 <sup>*</sup></label>
		<div class="controls">
		  <input type="text" id="input_email" name="tel" placeholder="电话" required>
		</div>
	  </div>
	  <div class="control-group">
		<label class="control-label">地址 <sup>*</sup></label>
		<div class="controls">
		  <input type="text" id="input_email" name="addr" placeholder="地址" required>
		</div>
	  </div>
	<div class="control-group">
			<div class="controls">
				<input type="hidden" name="email_create" value="1">
				<input type="hidden" name="is_new_customer" value="1">
				<input class="btn btn-large btn-success" type="submit" value="注册" />
			</div>
		</div>		
	</form>
</div>
</div>
		</div>
	</div>
</div>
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
	    	$("#divinfo").show();
	     	$("#erroinfo").html("用户名可用");
	     	$("#divinfo").css("background","#DBEAF9");
	     	$("#divinfo").css("border-color","#DBEAF9");
	     	$("#divinfo").css("color","#10A610");
	    }else{ 
	    	$("#divinfo").show(); 
	     	$("#erroinfo").html("用户名已存在");
	     	f1.username.value = "";
	    }  
	 }     
	});     
	}
	
	function checkpassword(){
	if($("#userpassword").val()!=$("#okpassword").val()){
	$("#divinfo").show(); 
	$("#divinfo").css("background","#F2DEDE");
	$("#divinfo").css("border-color","#F2DEDE");
	$("#divinfo").css("color","#CD6D48");
	$("#erroinfo").html("两次密码输入不一致");
	}else{
	$("#erroinfo").html("");
	}
	} 
	
	function changestatus(){
	$("#divinfo").css("display","none");
	}
	
	
	<%
	String suc = (String)request.getAttribute("suc");
	if(suc!=null){
	%>
	$("#divinfo").show();
	$("#erroinfo").html("注册成功,自动跳转到首页...");
	$("#divinfo").css("background","#DBEAF9");
	$("#divinfo").css("border-color","#DBEAF9");
	$("#divinfo").css("color","#10A610");
	
    window.setTimeout(slowAlert, 5000);
    function slowAlert() {
    location.replace("/soochowtrtravelwebsite/index.jsp");
    }
	<%}%>


	function up(tt)
	{
			    layer.open({
			      type: 2,
			      title: '上传文件',
			      shadeClose: true,
			      shade: false,
			      maxmin: true, //开启最大化最小化按钮
			      area: ['450px', '200px'],
			      content: '/soochowtrtravelwebsite/upload.jsp?Result='+tt
			    });
	}
</script>
</html>