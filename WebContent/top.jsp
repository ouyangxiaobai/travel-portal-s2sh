<%@ page language="java" import="java.util.*" pageEncoding="UTF-8"%>
<%@page import="com.model.Member"%>
<%@page import="com.model.Imgadv"%>
<%@page import="com.dao.CommonDAO"%>
<%@page import="com.util.Info"%>
<%@page import="com.model.Protype"%>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8">
    <title>旅游网站</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="">
    <meta name="author" content="">
	
    <link id="callCss" rel="stylesheet" href="themes/bootshop/bootstrap.min.css" media="screen"/>
    <link href="/soochowtrtravelwebsite/themes/css/base.css" rel="stylesheet" media="screen"/>
	<link href="/soochowtrtravelwebsite/themes/css/bootstrap-responsive.min.css" rel="stylesheet"/>
	<link href="themes/css/font-awesome.css" rel="stylesheet" type="text/css">
	<link href="themes/js/google-code-prettify/prettify.css" rel="stylesheet"/>
    <link rel="shortcut icon" href="themes/images/ico/favicon.ico">
    <link rel="apple-touch-icon-precomposed" sizes="144x144" href="themes/images/ico/apple-touch-icon-144-precomposed.png">
    <link rel="apple-touch-icon-precomposed" sizes="114x114" href="themes/images/ico/apple-touch-icon-114-precomposed.png">
    <link rel="apple-touch-icon-precomposed" sizes="72x72" href="themes/images/ico/apple-touch-icon-72-precomposed.png">
    <link rel="apple-touch-icon-precomposed" href="themes/images/ico/apple-touch-icon-57-precomposed.png">
	<style type="text/css" id="enject"></style>
	<style>
		/*验证码*/
		
		.upload-awrp {
			overflow: hidden;
			margin: 120px 0;
		}
		
		.code {
			font-family: Arial;
			font-style: italic;
			font-size: 30px;
			border: 0;
			padding: 2px 3px;
			letter-spacing: 3px;
			font-weight: bolder;
			float: left;
			cursor: pointer;
			width: 150px;
			height: 31px;
			line-height: 30px;
			text-align: center;
			vertical-align: middle;
			border: 1px solid #6D6D72;
		}
	</style>
  </head>
<body>
<div id="header">
<div class="container">
<div id="welcomeLine" class="row">
<%
String key = request.getParameter("key")==null?"":request.getParameter("key");
if(!key.equals("")){
	key = Info.getUTFStr(key);
}
CommonDAO dao = (CommonDAO)Info.getDao(request,"CommonDAO");
Member m = (Member)session.getAttribute("member");

ArrayList<Protype> flist = (ArrayList<Protype>)dao.findByHql("from Protype where delstatus='0' and fatherid='0'");
 %>
	<div class="span6"><%if(m!=null){Member member = (Member)dao.findById(m.getId(),"Member"); %>Welcome!<strong> <%=member.getRealname() %> </strong>你好<%}else{ %><%} %></div>
	<div class="span6">
	<div class="pull-right">
	    <%if(m==null){ %>
	    <a href="#login" role="button" data-toggle="modal" style="padding-right:0"><span >登录</span></a>&nbsp;|&nbsp;
	    <a href="register.jsp">注册<span class=""></span></a>&nbsp;|&nbsp;
	    <a href="forgetpwd.jsp">忘记密码<span class=""></span></a>
	    <%}else{ %>
	    <a href="memberExit.action">退出<span class=""></span></a>
	    <%} %>
	</div>
	</div>
</div>
<!-- Navbar ================================================== -->
<div id="logoArea" class="navbar">
<a id="smallScreen" data-target="#topMenu" data-toggle="collapse" class="btn btn-navbar">
	<span class="icon-bar"></span>
	<span class="icon-bar"></span>
	<span class="icon-bar"></span>
</a>
  <div class="navbar-inner">
    <a class="brand" href="index.jsp" style="font-size:30px;color:white;letter-spacing:5px ">旅游网站</a>
		<form class="form-inline navbar-search" method="post" action="search.jsp" >
		  <input id="srchFld" class="srchTxt" type="text" name="key" value="<%=key %>" />
		  <button type="submit" id="submitButton" class="btn btn-primary">Go</button>
        </form>
    <ul id="topMenu" class="nav pull-right">
     <li class=""><a href="index.jsp">首页</a></li>
     <li class=""><a href="search.jsp">旅游景点</a></li>
     <li class=""><a href="search1.jsp">游记攻略</a></li>
     <li class=""><a href="activelist.jsp">出游活动</a></li>
     <li class=""><a href="searchhotel.jsp">酒店住宿</a></li>
	 <li class=""><a href="newslist.jsp">新闻资讯</a></li>

	<li class=""><a href="chatlist.jsp">在线留言</a></li>
	 <li class="">
	 
	<div id="login" class="modal hide fade in" tabindex="-1" role="dialog" aria-labelledby="login" aria-hidden="false" >
		  <div class="modal-header">
			<button type="button" class="close" data-dismiss="modal" aria-hidden="true">×</button>
			<h3>登录</h3>
		  </div>
		  <div class="modal-body">
			<form name="loginForm" class="form-horizontal loginFrm" action="memberLogin.action" method="post">
			  <div class="control-group">								
				<input type="text" id="username" name="username" placeholder="登录名" onblur="check()" required>
			  </div>
			  <div class="control-group">
				<input type="password" id="userpassword" name="userpassword" placeholder="密码" required>
			  </div>
			  <div class="control-group">
				<input type="text" id="yzm" name="yzm" placeholder="验证码" required lay-verify="required" autocomplete="off" class="layui-input">
			  	<div class="layui-inline">
					      	<div id="check-code" style="overflow: hidden;">
								<div class="code" id="data_code"></div>
							</div>
					    </div>
			  </div>
			  <div class="control-group">
				<label class="checkbox">
				&nbsp;
				</label>
			  </div>
			</form>		
			<button type="submit" class="btn btn-success" id="loginbutton" onclick="login()">登录</button>
			<button class="btn" data-dismiss="modal" aria-hidden="true">关闭</button>
		  </div>
	</div>
	</li>
    </ul>
  </div>
</div>
</div>
</div>
<!-- Header End====================================================================== -->
<%
ArrayList<Imgadv> list = (ArrayList<Imgadv>)dao.findByHql("from Imgadv where 1=1 ");
int i=0;
%>
<div id="carouselBlk">
	<div id="myCarousel" class="carousel slide">
		<div class="carousel-inner">
		<%for(Imgadv img :list){ i++;%>
		  <div class="item <%if(i==1){ %>active<%} %>">
		  <div class="container">
			<!--  <a href="register.html"><img style="width:100%" src="themes/images/carousel/1.png" alt="special offers"/></a>-->
			<img style="width:100%;height: 300px;" src="/soochowtrtravelwebsite/upfile/<%=img.getFilename() %>" alt="special offers"/>
			<div class="carousel-caption">
				  <h4>Second Thumbnail label</h4>
				  <p>Cras justo odio, dapibus ac facilisis in, egestas eget quam. Donec id elit non mi porta gravida at eget metus. Nullam id dolor id nibh ultricies vehicula ut id elit.</p>
				</div>
		  </div>
		  </div>
		  <%} %>
		</div>
		<a class="left carousel-control" href="#myCarousel" data-slide="prev">&lsaquo;</a>
		<a class="right carousel-control" href="#myCarousel" data-slide="next">&rsaquo;</a>
	  </div> 
</div>
	<script src="themes/js/jquery.js" type="text/javascript"></script>
	<script src="themes/js/bootstrap.min.js" type="text/javascript"></script>
	<script src="themes/js/google-code-prettify/prettify.js"></script>
	
	<script src="themes/js/bootshop.js"></script>
    <script src="themes/js/jquery.lightbox-0.5.js"></script>
	
</body>
<script type="text/javascript">
$(document).ready(function(){
$("#loginbutton").click(function(){
var yzm=document.getElementById("yzm").value; 
var data_code = document.getElementById("data_code").innerHTML;

if($("#username").val()== "" || $("#userpassword").val()==""){
	alert("用户名和密码不能为空");
	return false;
}else if(yzm == "" || yzm.toLowerCase() != data_code.toLowerCase()){
	alert("验证码不正确");
	return false;
}else{
	loginForm.submit();
}

})
})

function check(){
	 var username=loginForm.username.value;
	 if(username != ''){
		 $.ajax({  
		        type: "POST",      
		         url: "usernamecheck.action", //servlet的名字     
		          data: "username="+username, 
		         success: function(data){ 
		    if(data==0){  
		     	alert("用户名不存在");
		     	loginForm.username.value = "";
		    }else{ 
		    }  
		 }     
		}); 
	}
}
</script>

<script type="text/javascript">
	/**
	 * 验证码
	 * @param {Object} o 验证码长度
	 */
	$.fn.code_Obj = function(o) {
		var _this = $(this);
		var options = {
			code_l: o.codeLength,//验证码长度
			codeChars: [0, 1, 2, 3, 4, 5, 6, 7, 8, 9,
				'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n', 'o', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y', 'z',
				'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', 'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z'
			],
			codeColors: ['#f44336', '#009688', '#cddc39', '#03a9f4', '#9c27b0', '#5e4444', '#9ebf9f', '#ffc8c4', '#2b4754', '#b4ced9', '#835f53', '#aa677e'],
			code_Init: function() {
				var code = "";
				var codeColor = "";
				var checkCode = _this.find("#data_code");
				for(var i = 0; i < this.code_l; i++) {
					var charNum = Math.floor(Math.random() * 52);
					code += this.codeChars[charNum];
				}
				for(var i = 0; i < this.codeColors.length; i++) {
					var charNum = Math.floor(Math.random() * 12);
					codeColor = this.codeColors[charNum];
				}
				console.log(code);
				if(checkCode) {
					checkCode.css('color', codeColor);
					checkCode.className = "code";
					checkCode.text(code);
					checkCode.attr('data-value', code);
				}
			}
		};

		options.code_Init();//初始化验证码
		_this.find("#data_code").bind('click', function() {
			options.code_Init();
		});
	};
</script>
<script type="text/javascript">
	/**
	 * 验证码
	 * codeLength:验证码长度
	 */
	$('#check-code').code_Obj({
		codeLength: 5
	});
</script>
</html>