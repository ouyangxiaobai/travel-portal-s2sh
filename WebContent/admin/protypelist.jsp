<%@ page language="java" import="java.util.*" pageEncoding="UTF-8"%>
<%@page import="com.dao.CommonDAO"%>
<%@page import="com.util.Info"%>
<%@page import="com.model.Protype"%>
<%@page import="com.util.PageManager"%>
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
String did = request.getParameter("did");
if(did!=null){
Protype pt = (Protype)dao.findById(did,"Protype");
pt.setDelstatus("1");
dao.update(pt);
}
String key = request.getParameter("key")==null?"":request.getParameter("key");
String hql = "from Protype where delstatus='0' and fatherid='0'";
String url = "protypelist.jsp?1=1";
if(!key.equals("")){
key = Info.getUTFStr(key);
hql+=" and typename like '%"+key+"%'";
url+="&key="+key;
}
hql+=" order by id desc";
PageManager pageManager = PageManager.getPage(url,10, request);
pageManager.doList(hql);
PageManager bean= (PageManager)request.getAttribute("page");
ArrayList<Protype> list=( ArrayList<Protype>)bean.getCollection();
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
      类别列表
    </div>
    <div class="row w3-res-tb">
      <div class="col-sm-5 m-b-xs">
        <form action="<%=path %>/admin/protypelist.jsp?1=1" method="post" id="searchform" name="searchform">
        <font style="font-size:12px;">市:</font><input type="text" class="input-sm form-control w-sm inline v-middle" style="width: 200px;" value="<%=key %>" placeholder="请输入标题" name="key">
        <button class="btn btn-sm btn-default">搜索</button>     
        </form>  
      </div>
      <button class="btn btn-sm btn-default" onclick="add('protypeadd.jsp?fatherid=0')">添加市</button>   
    </div>
    <div class="table-responsive">
      <table class="table table-striped b-t b-light">
        <thead>
          <tr>
            <th>市</th>
            <th>区</th>
          </tr>
        </thead>
        <tbody>
<% 
for(Protype protype:list){
%>
          <tr>
            <td>
            <%=protype.getTypename() %>
            <a href="protypeedit.jsp?id=<%=protype.getId() %>" title="编辑" class="active" ui-toggle-class=""><i class="fa fa-pencil"></i></a>
            <a href="protypelist.jsp?did=<%=protype.getId() %>" title="删除" class="active" ui-toggle-class=""><i class="fa fa-times text-danger text"></i></a>
            </td>
            <td>
            <a href="protypeadd.jsp?fatherid=<%=protype.getId() %>" title="编辑" class="active" ui-toggle-class=""><i class="fa fa-plus-square"></i></a>
            <% 
            ArrayList<Protype> childlist = (ArrayList<Protype>)dao.findByHql("from Protype where fatherid='"+protype.getId()+"' and delstatus='0'");
            for(Protype childprotype:childlist){
            %>
            
            <%=childprotype.getTypename() %>
            <a href="protypeedit.jsp?id=<%=childprotype.getId() %>" title="编辑" class="active" ui-toggle-class=""><i class="fa fa-pencil"></i></a>
            <a href="protypelist.jsp?did=<%=childprotype.getId() %>" title="删除" class="active" ui-toggle-class=""><i class="fa fa-times text-danger text"></i></a>
            &nbsp;&nbsp;
            <%} %>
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
</script>
</body>
</html>
