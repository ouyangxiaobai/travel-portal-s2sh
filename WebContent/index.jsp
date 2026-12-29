<%@ page language="java" import="java.util.*" pageEncoding="UTF-8"%>
<%@page import="com.dao.CommonDAO"%>
<%@page import="com.util.Info"%>
<%@page import="com.model.Jdinfo"%>
<%@page import="com.model.Protype"%>
<%@page import="com.model.Yjinfo"%>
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
    <link id="callCss" rel="stylesheet" href="<%=path %>/themes/bootshop/bootstrap.min.css" media="screen"/>
    <link href="/soochowtrtravelwebsite/themes/css/base.css" rel="stylesheet" media="screen"/>
	<link href="/soochowtrtravelwebsite/themes/css/bootstrap-responsive.min.css" rel="stylesheet"/>
	<link href="/soochowtrtravelwebsite/themes/css/font-awesome.css" rel="stylesheet" type="text/css">
	<link href="themes/js/google-code-prettify/prettify.css" rel="stylesheet"/>
    <link rel="shortcut icon" href="themes/images/ico/favicon.ico">
    <link rel="apple-touch-icon-precomposed" sizes="144x144" href="<%=path %>/themes/images/ico/apple-touch-icon-144-precomposed.png">
    <link rel="apple-touch-icon-precomposed" sizes="114x114" href="<%=path %>/themes/images/ico/apple-touch-icon-114-precomposed.png">
    <link rel="apple-touch-icon-precomposed" sizes="72x72" href="<%=path %>/themes/images/ico/apple-touch-icon-72-precomposed.png">
    <link rel="apple-touch-icon-precomposed" href="<%=path %>/themes/images/ico/apple-touch-icon-57-precomposed.png">
	<style type="text/css" id="enject"></style>
	<script type="text/javascript" src="<%=path %>/layer/jquery-2.0.3.min.js"></script>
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
<%
CommonDAO dao = (CommonDAO)Info.getDao(request,"CommonDAO");
ArrayList<Jdinfo> jdlist = (ArrayList<Jdinfo>)dao.findByHql(" from Jdinfo where delstatus='0'  order by id desc");
int b = 0;
ArrayList<Yjinfo> yjlist = (ArrayList<Yjinfo>)dao.findByHql(" from Yjinfo  where shstatus='通过' order by id desc");
 %>
		<div class="span9">		
			<div class="well well-small">
			<h4>最新游记 <small class="pull-right"></small></h4>
			<div class="row-fluid">
			<div id="featured" class="carousel slide">
			<div class="carousel-inner">
			
			  <div class="item active">
			  <ul class="thumbnails">
			  <%for(Yjinfo yj:yjlist){ b++;%>
				<li class="span3">
				  <div class="thumbnail">
				  <i class="tag"></i>
					<a href="yj_details.jsp?yjid=<%=yj.getId() %>"><img src="/soochowtrtravelwebsite/upfile/<%=yj.getImg() %>" style="height: 108.77px" alt=""></a>
					<div class="caption">
					  <h5><%=yj.getTitle() %></h5>
					   <h4><a class="btn" href="yj_details.jsp?yjid=<%=yj.getId() %>">查看</a>
					   </h4>
					</div>
				  </div>
				</li>
				
			  <%
				if(b%4==0&&yjlist.size()>4){
				%>
			  </ul>
			  </div>
			  <div class="item">
			  <ul class="thumbnails">
			  <%}} %>
			   </ul>
			  </div>
			  
			  </div>
			  <a class="left carousel-control" href="#featured" data-slide="prev">‹</a>
			  <a class="right carousel-control" href="#featured" data-slide="next">›</a>
			  </div>
			  </div>
		</div>
		<h4>最新景点 </h4>
			  <ul class="thumbnails">
			  
<%
int c=0;
for(Jdinfo jd:jdlist){
Protype sf = (Protype)dao.findById(jd.getFid(),"Protype");
Protype cs = (Protype)dao.findById(jd.getSid(),"Protype");
c++;
if(c==7){
break;
}
%>			  
				<li class="span3">
				  <div class="thumbnail">
					<a  href="jd_details.jsp?jdid=<%=jd.getId() %>"><img src="<%=path %>/upfile/<%=jd.getImg() %>"  style="width: 200px;height: 200px;" alt=""/></a>
					<div class="caption">
					  <h5><%=jd.getJdname() %></h5>
					  <p> 
						区划:<%=sf.getTypename() %>/<%=cs.getTypename() %>
					  </p>
					  
					  
					</div>
				  </div>
				</li>
<%} %>				
				
			  </ul>	
		</div>
		</div>
	</div>
</div>
<!-- Footer ================================================================== -->
<jsp:include page="foot.jsp"></jsp:include>
</body>
<script type="text/javascript">
function tocar(goodsid){ 
	 $.ajax({  
	        type: "POST",      
	         url: "carAdd.action", //servlet的名字     
	          data: "goodsid="+goodsid+"&num=1", 
	         success: function(data){       
	    if(data==0){ 
		layer.msg("添加购物车成功"); 
		$.ajax({
	    	type:"post",
	    	date:"",
	    	url:"updateTotal.action",
	    	success:function(msg){
	    	var arr = msg.split(",");
	    	$("#totalstr").html("$"+arr[0]);
			$("#carlist").html(arr[1]);
	    	}
	    	})
	    }else{ 
	    	layer.msg("请先登录"); 
	    }
	    }     
	});     
}



function tocollect(goodsid){ 
	 $.ajax({  
	        type: "POST",      
	         url: "collectAdd.action", //servlet的名字     
	          data: "goodsid="+goodsid, 
	         success: function(data){       
	    if(data==0){ 
		layer.msg("收藏成功"); 
	    }else if(data==1){
	    	layer.msg("请先登录");
		   }else{
			layer.msg("已经收藏过了");
		   }
	    }     
	});     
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