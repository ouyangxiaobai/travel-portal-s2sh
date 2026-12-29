<%@ page language="java" import="java.util.*" pageEncoding="UTF-8"%>
<%@page import="com.dao.CommonDAO"%>
<%@page import="com.util.Info"%>
<%@page import="com.model.Protype"%>
<%@page import="com.util.PageManager"%>
<%@page import="com.model.Jdinfo"%>
<%@page import="com.model.Hotelinfo"%>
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
	<script type="text/javascript" src="<%=path %>/layer/jquery-2.0.3.min.js"></script>
	<script type="text/javascript" src="<%=path %>/layer/layer.js"></script>
  </head>
<body>
<% 

CommonDAO dao = (CommonDAO)Info.getDao(request,"CommonDAO");
String jdname = request.getParameter("jdname")==null?"":request.getParameter("jdname");

String hql = "from Hotelinfo where 1=1 ";
if(!jdname.equals("")){
	jdname = Info.getUTFStr(jdname);
	hql += "  and (hotelname like '%"+jdname+"%' or addr like '%"+jdname+"%') ";
}
hql+="  order by id desc";
String url = "searchhotel.jsp?1=1&jdname="+jdname;
PageManager pageManager = PageManager.getPage(url,10, request);
pageManager.doList(hql);
PageManager bean= (PageManager)request.getAttribute("page");
ArrayList<Hotelinfo> list=( ArrayList<Hotelinfo>)bean.getCollection();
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
		<li><a href="index.jsp">首页</a> <span class="divider">/</span></li>
		<li class="active">搜索结果</li>
    </ul>
	<h4>酒店列表<small class="pull-right"><%=list.size() %>个酒店</small></h4>	
	<hr class="soft"/>
	<form class="form-horizontal span6" action="searchhotel.jsp" method="post">
		<div class="control-group">
		  <label class="control-label alignL">
		  <input type="text" id="jdname" name="jdname" value="<%=jdname %>" placeholder="酒店名称或地点"   >
		  <input class="btn btn-large btn-success" type="submit" value="检索" />
		  </label>
		</div>
	  </form>
	<div id="myTab" class="pull-right">
	 <a href="#listView" data-toggle="tab"><span class="btn btn-large"><i class="icon-list"></i></span></a>
	 <a href="#blockView" data-toggle="tab"><span class="btn btn-large btn-primary"><i class="icon-th-large"></i></span></a>
	</div>
<br class="clr"/>
<div class="tab-content">
	<div class="tab-pane" id="listView">
	
<%
for(Hotelinfo jd:list){ 
%>	
		<div class="row">	  
			<div class="span2">
			<img src="<%=path %>/upfile/<%=jd.getImg() %>" alt=""/>
			</div>
			<div class="span4">
				<h3><%=jd.getHotelname() %></h3>				
				<hr class="soft"/>
				<a class="btn btn-small pull-right" href="hotel_details.jsp?id=<%=jd.getId() %>">查看详情</a>
				<br class="clr"/>
			</div>
			<div class="span3 alignR">
			<form class="form-horizontal qtyFrm">
			
			<label class="checkbox">
				&nbsp;
			</label><br/>
				</form>
			</div>
	</div>
	<hr class="soft"/>
<%} %>	
	</div>

	<div class="tab-pane  active" id="blockView">
		<ul class="thumbnails">
<%for(Hotelinfo rowgoods:list){
%>
			<li class="span3">
			  <div class="thumbnail">
				<a href="hotel_details.jsp?id=<%=rowgoods.getId() %>"><img src="<%=path %>/upfile/<%=rowgoods.getImg() %>" style="width: 160px;height: 160px;" alt=""/></a>
				<div class="caption">
				  <h5><%=rowgoods.getHotelname() %></h5>
				  <p> 
				
				  </p>
				 
				</div>
			  </div>
			</li>
<%} %>
		  </ul>
	<hr class="soft"/>
	</div>
</div>
	<div class="pagination">
		<ul>
		<li><font style="font-family: '楷体'"> ${page.info }</font></li>
		</ul>
	</div>
<br class="clr"/>
</div>
</div></div>
</div>
<!-- MainBody End ============================= -->
<!-- Footer ================================================================== -->
	<jsp:include page="foot.jsp"></jsp:include>
</body>

<script type="text/javascript">
  
</script>
</html>