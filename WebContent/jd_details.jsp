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
String jdid = request.getParameter("jdid");
Jdinfo jd = (Jdinfo)dao.findById(jdid,"Jdinfo");
Protype fname = (Protype)dao.findById(jd.getFid(),"Protype");
Protype sname = (Protype)dao.findById(jd.getSid(),"Protype");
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
    <li><a href="jd_details.jsp?jdid=<%=jdid %>">景点</a> <span class="divider">/</span></li>
    <li class="active">景点详情</li>
    </ul>	
    <div id="hintdiv" style="display:none">
    <ul id="hintul" class="breadcrumb">
    <li> </li>
    </ul>
    </div>
	<div class="row">	  
			<div id="gallery" class="span3">
            <a href="/soochowtrtravelwebsite/upfile/<%=jd.getImg() %>" title="<%=jd.getJdname() %>">
				<img src="/soochowtrtravelwebsite/upfile/<%=jd.getImg() %>" style="width: 100%" alt="<%=jd.getJdname() %>"/>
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
				<h3><%=jd.getJdname() %> </h3>
				<hr class="soft"/>
				  <div class="control-group">
					
					<div class="controls">
					<input type="hidden" name="jdid" id="jdid" value="<%=jdid %>">
					标签:<%=jd.getTag() %>
					</div>
				  </div>
				
				<hr class="soft clr"/>
				<p>
				特色:<%=jd.getTs() %>
				</p>
				
				<p>
				综合评分:
				<%ArrayList<Pingjia> plist = (ArrayList<Pingjia>)dao.findByHql("from Pingjia where jdid='"+jd.getId()+"'"); 
				int pjnum = plist.size();
				int s = 0;
				for(Pingjia pp:plist){
					s += pp.getScore();
				}
				DecimalFormat  df   = new DecimalFormat("######0.00"); 
				%>
				<%if(plist.size()>0){ %>
				<%=df.format(Double.valueOf(s)/Double.valueOf(pjnum)) %>分
				<%}else{ %>
				<%=s %>分
				<%} %>
				</p>
				<a class="btn btn-small pull-right" href="#detail">更多</a>
				<br class="clr"/>
			<a href="#" name="detail"></a>
			<hr class="soft"/>
			</div>
			
			<div class="span9">
            <ul id="productDetail" class="nav nav-tabs">
              <li class="active"><a href="#home" data-toggle="tab">景点详情</a></li>
              <li><a href="#profile" data-toggle="tab">评价</a></li>
            </ul>
            <div id="myTabContent" class="tab-content">
              <div class="tab-pane fade active in" id="home">
			  <h4>景点信息</h4>
                <table class="table table-bordered">
				<tbody>
				<tr class="techSpecRow"><th colspan="2"><%=jd.getJdname() %></th></tr>
				<tr class="techSpecRow"><td class="techSpecTD1">区划:</td><td class="techSpecTD2"><%=fname.getTypename() %>/<%=sname.getTypename() %></td></tr>
				</tbody>
				</table>
				<table class="table table-bordered">
				<tbody>
				<tr class="techSpecRow"><th colspan="2">相关游记</th></tr>
				<%ArrayList<Yjinfo> yjlist = (ArrayList<Yjinfo>)dao.findByHql("from Yjinfo where jdid='"+jd.getId()+"' order by savetime desc");
				for(Yjinfo yj:yjlist){ %>
				<tr class="techSpecRow"><td class="techSpecTD1"><a href="yj_details.jsp?yjid=<%=yj.getId() %>"><%=yj.getTitle() %></a></td><td><%=yj.getSavetime() %></td></tr>
				<%} %>
				</tbody>
				</table>
				
				
				<h5>景点简介</h5>
				<p>
				<%=jd.getNote() %>
				</p>

              </div>
		<div class="tab-pane fade" id="profile">
		<br class="clr"/>
		<hr class="soft"/>
		<div class="tab-content">
			<div class="tab-pane active" id="listView">
			
<% 
String hql = "from Pingjia where jdid='"+jdid+"'";
PageManager pageManager = PageManager.getPage("/soochowtrtravelwebsite/jd_details.jsp?1=1&jdid="+jdid,10, request);
pageManager.doList(hql);
PageManager bean= (PageManager)request.getAttribute("page");
ArrayList<Pingjia> pjlist=( ArrayList<Pingjia>)bean.getCollection(); 
for(Pingjia pingjia:pjlist){
Member pjmember = (Member)dao.findById(pingjia.getMemberid(),"Member");
%>			
				<div class="row">	  
					<div class="span2" >
						<img src="<%=path %>/upfile/<%=pjmember.getFilename() %>" alt="" style="width: 60px;height: 60px; border-radius:30px 30px;"/>&nbsp;&nbsp;<%=pjmember.getRealname() %>&nbsp;&nbsp;评分:<%=pingjia.getScore() %>分
					</div>
					<div class="span4" style='border:0px solid red;width: 90%;border-bottom: 0px;'>
					 
						<p style="margin-left: 50px;"><%=pingjia.getContent() %></p>
					</div>
					<div class="span4" style='border:0px solid red;width: 90%;text-align: right;'>
						<a class="" href="javascript:void(0)">发布时间:<%=pingjia.getSavetime() %></a>
					</div>
			</div>
			<hr class="soft"/>
<%} %>			
			<div >${page.info }</div>
		</div>
		</div>
		<br class="clr">
		
		<div>
		<form action="pingjiaAdd.action" method="post">
		<input type="hidden" name="jdid" value="<%=jdid %>">
		  <div class="control-group">
		  		<select name="score" required>
			  		 <option value="" selected="selected">选择评分</option>
				     <option value="5">5</option>
				     <option value="4">4</option>
				     <option value="3">3</option>
				     <option value="2">2</option>
				     <option value="1">1</option>
			   </select><br/>
              <textarea rows="3" id="textarea" name="content" class="input-xlarge" placeholder="评价内容" required oninvalid="setCustomValidity('评价内容不能为空')" oninput="setCustomValidity('');"></textarea>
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