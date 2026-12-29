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
String yjid = request.getParameter("yjid");
Yjinfo yj = (Yjinfo)dao.findById(yjid,"Yjinfo");
Jdinfo jd = (Jdinfo)dao.findById(yj.getJdid(),"Jdinfo");
Member member = (Member)session.getAttribute("Member");
Member mb = (Member)dao.findById(yj.getMid(),"Member");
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
    <li><a href="yj_details.jsp?yjid=<%=yjid %>">游记</a> <span class="divider">/</span></li>
    <li class="active">游记详情</li>
    </ul>	
    <div id="hintdiv" style="display:none">
    <ul id="hintul" class="breadcrumb">
    <li> </li>
    </ul>
    </div>
	<div class="row">	  
			<div id="gallery" class="span3">
            <a href="/soochowtrtravelwebsite/upfile/<%=yj.getImg() %>" title="<%=yj.getTitle() %>">
				<img src="/soochowtrtravelwebsite/upfile/<%=yj.getImg() %>" style="width: 100%" alt="<%=yj.getTitle() %>"/>
            </a>
            <div style="width: 100%;height: 10px;"></div>
			<div id="differentview" class="moreOptopm carousel slide">
                <div class="carousel-inner">
                  <div class="item active">
                   <a href="/soochowtrtravelwebsite/upfile/<%=yj.getImg() %>"> <img style="width:29%" src="/soochowtrtravelwebsite/upfile/<%=yj.getImg() %>" alt=""/></a>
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
				<h3><%=yj.getTitle() %> </h3>
				<hr class="soft"/>
				  <div class="control-group">
					
					<div class="controls">
					景点:<a href="jd_details.jsp?jdid=<%=jd.getId() %>"><%=jd.getJdname() %></a>
					<%=mb.getRealname()%>/<%=yj.getSavetime() %>
					</div>
				  </div>
				
				<br class="clr"/>
			<a href="#" name="detail"></a>
			<hr class="soft"/>
			</div>
			
			<div class="span9">
            <ul id="productDetail" class="nav nav-tabs">
              <li class="active"><a href="#home" data-toggle="tab">游记详情</a></li>
              <li><a href="#profile" data-toggle="tab">评价</a></li>
            </ul>
            <div id="myTabContent" class="tab-content">
              <div class="tab-pane fade active in" id="home">
			  
				
				
				<h5>详情</h5>
				<p>
				<%=yj.getNote() %>
				</p>

              </div>
		<div class="tab-pane fade" id="profile">
		<br class="clr"/>
		<hr class="soft"/>
		<div class="tab-content">
			<div class="tab-pane active" id="listView">
			
<% 
String hql = "from Pj where yjid='"+yjid+"'";
PageManager pageManager = PageManager.getPage("/soochowtrtravelwebsite/yj_details.jsp?1=1&yjid="+yjid,10, request);
pageManager.doList(hql);
PageManager bean= (PageManager)request.getAttribute("page");
ArrayList<Pj> pjlist=( ArrayList<Pj>)bean.getCollection(); 
for(Pj pj:pjlist){
Member pjmember = (Member)dao.findById(pj.getMemberid(),"Member");
%>			
				<div class="row">	  
					<div class="span2" >
						<img src="<%=path %>/upfile/<%=pjmember.getFilename() %>" alt="" style="width: 60px;height: 60px; border-radius:30px 30px;"/>&nbsp;&nbsp;<%=pjmember.getRealname() %>
					</div>
					<div class="span4" style='border:0px solid red;width: 90%;border-bottom: 0px;'>
					 
						<p style="margin-left: 50px;"><%=pj.getNote() %></p>
					</div>
					<div class="span4" style='border:0px solid red;width: 90%;text-align: right;'>
						<a class="" href="javascript:void(0)">发布时间:<%=pj.getSavetime() %></a>
					</div>
			</div>
			<hr class="soft"/>
<%} %>			
			<div >${page.info }</div>
		</div>
		</div>
		<br class="clr">
		
		<div>
		<form action="pjAdd.action" method="post">
		<input type="hidden" name="yjid" value="<%=yjid %>">
		  <div class="control-group">
              <textarea rows="3" id="textarea" name="note" class="input-xlarge" placeholder="评价内容" required oninvalid="setCustomValidity('评价内容不能为空')" oninput="setCustomValidity('');"></textarea>
          </div>
          <input class="btn  btn-success" type="submit" value="提交" />
		</form>
		</div>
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