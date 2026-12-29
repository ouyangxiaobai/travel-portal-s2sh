<%@ page language="java" import="java.util.*" pageEncoding="UTF-8"%>
<%@page import="com.dao.CommonDAO"%>
<%@page import="com.util.Info"%>
<%@page import="com.model.Protype"%>
<%@page import="com.model.Member"%>
<%@page import="com.model.Pingjia"%>
<%@page import="com.model.Jdinfo"%>
<%@page import="com.util.PageManager"%>
<%@page import="com.model.Yjinfo"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="com.model.Hotelinfo"%>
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
String id = request.getParameter("id");
Hotelinfo jd = (Hotelinfo)dao.findById(id,"Hotelinfo");
Member member = (Member)session.getAttribute("Member");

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
    <li><a href="hotel_details.jsp?id=<%=id %>">酒店</a> <span class="divider">/</span></li>
    <li class="active">酒店详情</li>
    </ul>	
    <div id="hintdiv" style="display:none">
    <ul id="hintul" class="breadcrumb">
    <li> </li>
    </ul>
    </div>
	<div class="row">	  
			<div id="gallery" class="span3">
            <a href="/soochowtrtravelwebsite/upfile/<%=jd.getImg() %>" title="<%=jd.getHotelname() %>">
				<img src="/soochowtrtravelwebsite/upfile/<%=jd.getImg() %>" style="width: 100%" alt="<%=jd.getHotelname() %>"/>
            </a>
            <div style="width: 100%;height: 10px;"></div>
			<div id="differentview" class="moreOptopm carousel slide">
                <div class="carousel-inner">
                  <div class="item active">
                   <a href="/soochowtrtravelwebsite/upfile/<%=jd.getImg() %>"> <img style="width:29%" src="/soochowtrtravelwebsite/upfile/<%=jd.getImg() %>" alt=""/></a>
                  </div>
                </div>
              <!--  
			  <a class="left carousel-control" href="#myCarousel" data-slide="prev">‹</a>
              <a class="right carousel-control" href="#myCarousel" data-slide="next">›</a> 
			  -->
              </div>
			  
			 <div class="btn-toolbar">
			</div>
			</div>
			<div class="span6">
				<h3><%=jd.getHotelname() %> </h3>
				<hr class="soft"/>
				  <div class="control-group">
					
					<div class="controls">
					电话:<%=jd.getTel() %>
					</div>
				  </div>
				
				<hr class="soft clr"/>
				<p>
				地址:<%=jd.getAddr() %>
				</p>
				
				
				
				
				<a class="btn btn-small pull-right" href="#detail">更多</a>
				<br class="clr"/>
			<a href="#" name="detail"></a>
			<hr class="soft"/>
			</div>
			
			<div class="span9">
            <ul id="productDetail" class="nav nav-tabs">
              <li class="active"><a href="#home" data-toggle="tab">酒店详情</a></li>
            </ul>
            <div id="myTabContent" class="tab-content">
              <div class="tab-pane fade active in" id="home">
				<h5>酒店简介</h5>
				<p>
				<%=jd.getNote() %>
				</p>

              </div>
		<div class="tab-pane fade" id="profile">
		<br class="clr"/>
		<hr class="soft"/>
		
		<br class="clr">
		
		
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