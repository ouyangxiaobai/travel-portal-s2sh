<%@ page language="java" import="java.util.*" pageEncoding="UTF-8"%>
<%@page import="com.dao.CommonDAO"%>
<%@page import="com.util.Info"%>
<%@page import="com.model.Member"%>
<%@page import="com.model.Jdinfo"%>
<%@page import="com.model.Bwl"%>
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
	<script src="<%=path %>/layer/jquery-2.0.3.min.js"></script>
	<script type="text/javascript" src="<%=path %>/layer/layer.js"></script>
    <script type="text/javascript" src="<%=path %>/js/My97DatePicker/WdatePicker.js"></script>
    <script type="text/javascript" src="<%=path %>/admin/js/popup.js"></script>
    <script type="text/javascript" src="<%=path %>/layer/layer.js"></script>
    
  </head>
<body>
<% 
CommonDAO dao = (CommonDAO)Info.getDao(request,"CommonDAO");
Member m = (Member)session.getAttribute("member");
Member member = (Member)dao.findById(m.getId(),"Member");


String id = request.getParameter("id");
Bwl b = (Bwl)dao.findById(id,"Bwl");
%>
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
		<li class="active">编辑计划</li>
    </ul>
	<h3> 编辑计划</h3>	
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
	<form class="form-horizontal" name="f1" action="bwlEdit.action?id=<%=id %>" method="post">
	<div class="alert alert-block alert-error fade in" id="divinfo" style="display: none;">
		<button type="button" onclick="changestatus()" class="close" >×</button>
		<div id="erroinfo"></div>
	 </div>	
	 
	  
		 
		 <div class="control-group">
			<label class="control-label" for="inputLnam">出行地点 <sup>*</sup></label>
			<div class="controls">
			  <input type="text" id="addr" name=addr value="<%=b.getAddr() %>" placeholder="出行地点"   required oninvalid="setCustomValidity('请输入出行地点')" oninput="setCustomValidity('');">
			</div>
		 </div>
	<div class="control-group">
			<label class="control-label" for="inputLnam">预计出行日期 <sup>*</sup></label>
			<div class="controls">
			  <input type="date" id="rq" name=rq value="<%=b.getRq() %>" placeholder="预计出行日期"   required oninvalid="setCustomValidity('请输入预计出行日期')" oninput="setCustomValidity('');">
			</div>
		 </div>
	      
		<div class="control-group">
		<label class="control-label">备注<sup>*</sup></label>
		<div class="controls">
			 <input type="text" id="note" name=note value="<%=b.getNote() %>" placeholder="备注"    oninvalid="setCustomValidity('请输入备注')" oninput="setCustomValidity('');">
		</div>
	    </div>
	    
	    
	  
	<div class="control-group">
			<div class="controls">
				<input type="hidden" name="email_create" value="1">
				<input type="hidden" name="is_new_customer" value="1">
				<input class="btn btn-large btn-success" type="submit" value="提交" />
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