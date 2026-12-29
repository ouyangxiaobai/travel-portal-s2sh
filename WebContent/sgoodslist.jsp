<%@ page language="java" import="java.util.*" pageEncoding="UTF-8"%>
<%@page import="com.dao.CommonDAO"%>
<%@page import="com.util.Info"%>
<%@page import="com.model.Protype"%>
<%@page import="com.util.PageManager"%>
<%@page import="com.model.Jdinfo"%>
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
String fid = request.getParameter("fid");
String sid = request.getParameter("sid");
Protype fprotype = (Protype)dao.findById(fid,"Protype");
Protype sprotype = (Protype)dao.findById(sid,"Protype");
String hql = "from Jdinfo where delstatus='0' and sid='"+sid+"' order by id desc";
String url = "sgoodslist.jsp?1=1&fid="+fid+"&sid="+sid;
PageManager pageManager = PageManager.getPage(url,10, request);
pageManager.doList(hql);
PageManager bean= (PageManager)request.getAttribute("page");
ArrayList<Jdinfo> list=( ArrayList<Jdinfo>)bean.getCollection();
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
		<li class="active"><%=fprotype.getTypename() %><span class="divider">/</span></li>
		<li class="active"><%=sprotype.getTypename() %></li>
    </ul>
	<h4>景点列表<small class="pull-right"><%=list.size() %>个景点</small></h4>	
	<hr class="soft"/>
	<form class="form-horizontal span6">
		<div class="control-group">
		  <label class="control-label alignL"></label>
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
for(Jdinfo jd:list){
Protype sf = (Protype)dao.findById(jd.getFid(),"Protype");
Protype cs = (Protype)dao.findById(jd.getSid(),"Protype"); %>	
		<div class="row">	  
			<div class="span2">
			<img src="<%=path %>/upfile/<%=jd.getImg() %>" alt=""/>
			</div>
			<div class="span4">
				<h3><%=jd.getJdname() %></h3>				
				<hr class="soft"/>
				<p>
				省份/城市:<%=sf.getTypename() %>/<%=cs.getTypename() %><br/>
				特色:<%=jd.getTs() %>
				</p>
				<a class="btn btn-small pull-right" href="jd_details.jsp?jdid=<%=jd.getId() %>">查看详情</a>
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
<%for(Jdinfo rowgoods:list){
Protype sf = (Protype)dao.findById(rowgoods.getFid(),"Protype");
Protype cs = (Protype)dao.findById(rowgoods.getSid(),"Protype");%>
			<li class="span3">
			  <div class="thumbnail">
				<a href="jd_details.jsp?jdid=<%=rowgoods.getId() %>"><img src="<%=path %>/upfile/<%=rowgoods.getImg() %>" style="width: 160px;height: 160px;" alt=""/></a>
				<div class="caption">
				  <h5><%=rowgoods.getJdname() %></h5>
				  <p> 
					省份/城市:<%=sf.getTypename() %>/<%=cs.getTypename() %><br/>
				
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
  function tocar(id){ 
		 $.ajax({  
		        type: "POST",      
		         url: "carAdd.action", //servlet的名字     
		          data: "goodsid="+id+"&num="+1, 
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
</script>
</html>