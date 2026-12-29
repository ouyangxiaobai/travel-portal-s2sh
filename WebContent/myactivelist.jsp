<%@ page language="java" import="java.util.*" pageEncoding="UTF-8"%>
<%@page import="com.dao.CommonDAO"%>
<%@page import="com.util.Info"%>
<%@page import="com.model.News"%>
<%@page import="com.model.Member"%>
<%@page import="com.model.Yjinfo"%>
<%@page import="com.util.PageManager"%>
<%@page import="com.model.Actives"%>
<%@page import="com.model.Bminfo"%>
<%
String path = request.getContextPath();
String basePath = request.getScheme()+"://"+request.getServerName()+":"+request.getServerPort()+path+"/";
%>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8">
    <title>旅游网站</title>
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
  </head>
<body>
<% 
CommonDAO dao = (CommonDAO)Info.getDao(request,"CommonDAO");
Member membersession = (Member)session.getAttribute("member");
String hql = " from Actives where 1=1 and mid='"+membersession.getId()+"' and delstatus='0' ";
String url = "/soochowtrtravelwebsite/myactivelist.jsp?1=1";
String key = request.getParameter("key")==null?"":request.getParameter("key");
String key1 = request.getParameter("key1")==null?"":request.getParameter("key1");
String f = request.getParameter("f");
if(f==null)
{
key = Info.getUTFStr(key);
}

if(!key.equals(""))
{
 hql+=" and (title like'%"+key+"%')";
url+="&key="+key;
}
if(!key1.equals(""))
{
 hql+=" and (jdid ='"+key1+"')";
	url+="&key1="+key1;
}
hql += " order by id desc";
%>
<jsp:include page="top.jsp"></jsp:include>
<!-- Header End====================================================================== -->
<div id="mainBody">
	<div class="container">
	<div class="row">
<!-- Sidebar ================================================== -->
<jsp:include page="left.jsp"></jsp:include>
<!-- Sidebar end=============================================== -->
	<div class="span9" id="mainCol">
    <ul class="breadcrumb">
		<li><a href="index.html">Home</a> <span class="divider">/</span></li>
		<li class="active">我的出游活动</li>
    </ul>
	<h3> 我的出游活动&nbsp;&nbsp;&nbsp;&nbsp;<input class="btn btn-large btn-success" onclick="javascript:add()" type="button" value="新增" /></h3>	
	
	<hr class="soft"/>
<%
String did = request.getParameter("did");
if(did!=null){
	Actives a = (Actives)dao.findById(did,"Actives");
	a.setDelstatus("1");
	dao.update(a);
}
PageManager pageManager = PageManager.getPage(url,10, request);
pageManager.doList(hql);
PageManager bean= (PageManager)request.getAttribute("page");
ArrayList<Actives> list=( ArrayList<Actives>)bean.getCollection(); 
for(Actives a:list){ 
	
%>
	<h5><a href="active_details.jsp?aid=<%=a.getId() %>"><%=a.getTitle() %></a></h5><a href="myactiveedit.jsp?id=<%=a.getId() %>">[编辑]</a><a href="myactivelist.jsp?did=<%=a.getId() %>">[删除]</a>
	<br/>
	报名人员：<br/>
	<%ArrayList<Bminfo> bmlist = (ArrayList<Bminfo>)dao.findByHql("from Bminfo where aid='"+a.getId()+"'"); 
	for(Bminfo bm:bmlist){
		Member bmmb = (Member)dao.findById(bm.getMid(),"Member");
	%>
	<%=bmmb.getRealname() %>&nbsp;&nbsp;&nbsp;&nbsp;<%=bmmb.getTel() %><br/>
	<%} %>
	<br/>
	发布日期:<%=a.getSavetime() %>
	
	<br/>
<%} %>
${page.info }
</div>
</div></div>
</div>
<!-- MainBody End ============================= -->
<!-- Footer ================================================================== -->
<jsp:include page="foot.jsp"></jsp:include>
</body>
<script type="text/javascript">
	function add(){
		location.href="myactiveadd.jsp"
	}
</script>
</html>