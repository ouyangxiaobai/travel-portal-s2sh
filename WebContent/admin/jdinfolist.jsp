<%@ page language="java" import="java.util.*" pageEncoding="UTF-8"%>
<%@page import="com.dao.CommonDAO"%>
<%@page import="com.util.Info"%>
<%@page import="com.model.Protype"%>
<%@page import="com.util.PageManager"%>
<%@page import="com.model.Jdinfo"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%
String path = request.getContextPath();
String basePath = request.getScheme()+"://"+request.getServerName()+":"+request.getServerPort()+path+"/";
%>
<!DOCTYPE html>
<html>
<head>
<title>旅游网站</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<meta name="keywords" content="Visitors Responsive web template, Bootstrap Web Templates, Flat Web Templates, Android Compatible web template, 
Smartphone Compatible web template, free webdesigns for Nokia, Samsung, LG, SonyEricsson, Motorola web design" />
<script type="application/x-javascript"> addEventListener("load", function() { setTimeout(hideURLbar, 0); }, false); function hideURLbar(){ window.scrollTo(0,1); } </script>
<!-- bootstrap-css -->
<link rel="stylesheet" href="css/bootstrap.min.css" >
<!-- //bootstrap-css -->
<!-- Custom CSS -->
<link href="css/style.css" rel='stylesheet' type='text/css' />
<link href="css/style-responsive.css" rel="stylesheet"/>
<!-- font CSS -->
<link href='//fonts.googleapis.com/css?family=Roboto:400,100,100italic,300,300italic,400italic,500,500italic,700,700italic,900,900italic' rel='stylesheet' type='text/css'>
<!-- font-awesome icons -->
<link rel="stylesheet" href="css/font.css" type="text/css"/>
<link href="css/font-awesome.css" rel="stylesheet"> 
<!-- //font-awesome icons -->
<script src="js/jquery2.0.3.min.js"></script>
</head>
<body>
<%	 
CommonDAO dao = (CommonDAO)Info.getDao(request,"CommonDAO");

String hql = " from Jdinfo where 1=1 and delstatus='0' ";
String url = "/soochowtrtravelwebsite/admin/jdinfolist.jsp?1=1";
String key = request.getParameter("key")==null?"":request.getParameter("key");
String key1 = request.getParameter("key1")==null?"":request.getParameter("key1");
String key2 = request.getParameter("key2")==null?"":request.getParameter("key2");
String f = request.getParameter("f");
if(f==null)
{
key = Info.getUTFStr(key);
}

if(!key.equals(""))
{
 hql+=" and (jdname like'%"+key+"%')";
url+="&key="+key;
}
if(!key1.equals(""))
{
 hql+=" and (fid ='"+key1+"')";
	url+="&key1="+key1;
}
if(!key2.equals(""))
{
 hql+=" and (sid ='"+key2+"')";
url+="&key2="+key2;
}
hql+=" order by id desc";
String did = request.getParameter("did");
if(did!=null)
{
		Jdinfo jd = (Jdinfo)dao.findById(did,"Jdinfo");
		jd.setDelstatus("1");
 	dao.update(jd);
}

ArrayList<Protype> fprotypelist = (ArrayList<Protype>)dao.findByHql("from Protype where delstatus='0' and fatherid='0'"); 
ArrayList<Protype> sprotypelist = (ArrayList<Protype>)dao.findByHql("from Protype where  fatherid='"+key1+"'"); 
PageManager pageManager = PageManager.getPage("/soochowtrtravelwebsite/admin/jdinfolist.jsp?1=1",10, request);
pageManager.doList(hql);
PageManager bean= (PageManager)request.getAttribute("page");
ArrayList<Jdinfo> list=( ArrayList<Jdinfo>)bean.getCollection(); 
%>
<section id="container">
<!--header start-->
<header class="header fixed-top clearfix">
<jsp:include page="top.jsp"></jsp:include>
</header>
<!--header end-->
<!--sidebar start-->
<aside>
  <jsp:include page="left.jsp"></jsp:include>
</aside>
<!--sidebar end-->
<!--main content start-->
<section id="main-content">
	<section class="wrapper">
		<div class="table-agile-info">
  <div class="panel panel-default">
    <div class="panel-heading">
      景点信息列表
    </div>
    <div class="row w3-res-tb">
      <div class="col-sm-5 m-b-xs" style="border:0px solid red;width: 700px;">
        <form action="<%=path %>/admin/jdinfolist.jsp?1=1" method="post" id="searchform" name="searchform">
        <font style="font-size:12px;">景点名称</font>
        <input type="text" class="input-sm form-control w-sm inline v-middle" style="width: 200px;" value="<%=key %>" placeholder="景点名称" name="key">
        <select id="key1" name="key1" onChange="Change_Select()" class="input-sm form-control w-sm inline v-middle">
          <option value="">请选择市</option>
          <%
          for(Protype fprotype:fprotypelist){%>
   		  <option value="<%=fprotype.getId() %>" <%if(key1.equals(fprotype.getId().toString())){out.print("selected==selected");} %>><%=fprotype.getTypename() %></option>
   		  <%} %>
        </select>
        <select id="key2" name="key2" class="input-sm form-control w-sm inline v-middle">
          <option value="">请选择区</option>
            <%
	   		for(Protype sprotype:sprotypelist){%>
	   		<option value="<%=sprotype.getId() %>" <%if(key2.equals(sprotype.getId().toString())){out.print("selected==selected");} %>><%=sprotype.getTypename() %></option>
	   		<%} %>
        </select>
        <button class="btn btn-sm btn-default">搜索</button>     
        </form>  
      </div>
      <button class="btn btn-sm btn-default" onclick="add('jdinfoadd.jsp')">添加景点</button>   
    </div>
    <div class="table-responsive">
      <table class="table table-striped b-t b-light">
        <thead>
          <tr>
	         <th>景点名称</th>
	         <th>市</th>
	         <th>区</th>
	         <th>标签</th>
	         <th>评价</th>
            <th>操作</th>
          </tr>
        </thead>
        <tbody>
<% 
for(Jdinfo jd:list){
Protype fmap = (Protype)dao.findById(jd.getFid(),"Protype");
Protype smap = (Protype)dao.findById(jd.getSid(),"Protype");
%>
          <tr>
          <td><%=jd.getJdname() %></td>
          <td><%=fmap.getTypename() %></td>
          <td><%=smap.getTypename() %></td>
          <td><%=jd.getTag() %></td>
          <td><a href="jdpj.jsp?jdid=<%=jd.getId() %>">查看</a></td>
            <td>
            <a href="jdinfoedit.jsp?id=<%=jd.getId() %>" title="编辑" class="active" ui-toggle-class=""><i class="fa fa-pencil"></i></a>
            <a href="jdinfolist.jsp?did=<%=jd.getId() %>" title="删除" class="active" ui-toggle-class=""><i class="fa fa-times text-danger text"></i></a>
            </td>
          </tr>
<%} %>
        </tbody>
      </table>
    </div>
    <footer class="panel-footer">
      <div class="row">
        
        <div class="col-sm-5 text-center">
        </div>
        <div class="col-sm-7 text-right text-center-xs">                
          <ul class="pagination pagination-sm m-t-none m-b-none">
            <li>
           <font style="font-family: '楷体'"> ${page.info }</font>
            </li>
          </ul>
        </div>
      </div>
    </footer>
  </div>
</div>
</section>
 <!-- footer -->
		<jsp:include page="foot.jsp"></jsp:include>
  <!-- / footer -->
</section>

<!--main content end-->
</section>
<script src="js/bootstrap.js"></script>
<script src="js/jquery.dcjqaccordion.2.7.js"></script>
<script src="js/scripts.js"></script>
<script src="js/jquery.slimscroll.js"></script>
<script src="js/jquery.nicescroll.js"></script>
<!--[if lte IE 8]><script language="javascript" type="text/javascript" src="js/flot-chart/excanvas.min.js"></script><![endif]-->
<script src="js/jquery.scrollTo.js"></script>
<script type="text/javascript">
function add(url){
location.replace(url);
}


$(function(){
	  var key2 = $("#key2");
	  //var opt = $("#key2 option");
	  $('#key1').change(function(){
      	  $.ajax({
	        	  url:"searchsontype.action?fatherid="+$('#key1').val(),
	        	  datetype:"json",
	        	  type:"post",
	        	  contentType: "application/Json; charset=UTF-8",
	        	  success:function(msg){
		        	  key2.empty();
		        	  //key2.append("<option value=\"\">请选择</option>");
		        	  key2.append(msg);
	  		  }
	  		});
		});
	});
</script>
</body>
</html>
