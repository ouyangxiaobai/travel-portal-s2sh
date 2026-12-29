<%@ page language="java" import="java.util.*" pageEncoding="UTF-8"%>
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
<script type="text/javascript" src="<%=path %>/admin/js/jquery2.0.3.min.js"></script>
</head>
<SCRIPT language=javascript>
window.onload=function (){
	$(".sub-menu").hide();
	$(".sub-menu").show();
	//$("#news1").show();
	$(".sub").show();
}
</SCRIPT>
<body>
    <div id="sidebar" class="nav-collapse">
        <!-- sidebar menu start-->
        <div class="leftside-navigation">
            <ul class="sidebar-menu" id="nav-accordion">
                <li>
                    <a class="active" href="<%=path %>/admin/index.jsp">
                        <i class="fa fa-dashboard"></i>
                        <span>首页</span>
                    </a>
                </li>
              <!--  
                <li class="sub-menu"  id="sysmsg">
                    <a href="javascript:;">
                        <i class="fa fa-book"></i>
                        <span>系统管理</span>
                    </a>
                    <ul class="sub"  >
						<li ><a href="showAbout.do?id=1&pagemsg=sysmsg">关于我们</a></li>
						<li><a href="glyphicon.html">滚动图片</a></li>
                        <li><a href="grids.html">新闻管理</a></li>
                    </ul>
                </li>
                 --> 
                 <li class="sub-menu">
                    <a href="javascript:;">
                        <i class="fa fa-book"></i>
                        <span>系统信息</span>
                    </a>
                    <ul class="sub">
						<li><a href="imgadvadd.jsp">新增滚动图片</a></li>
						<li><a href="imgadvlist.jsp">滚动图片</a></li>
                    </ul>
                </li>
                
                <li class="sub-menu">
                    <a href="javascript:;">
                        <i class="fa fa-book"></i>
                        <span>用户管理</span>
                    </a>
                    <ul class="sub">
						<li><a href="memberlist.jsp">会员信息</a></li>
                    </ul>
                </li>
                
                <li class="sub-menu" id="news">
                    <a href="javascript:;">
                        <i class="fa fa-book"></i>
                        <span>业务管理</span>
                    </a>
                    <ul class="sub" id="news1">
						<li><a href="newslist.jsp">新闻列表</a></li>
						<li><a href="protypelist.jsp">区划列表</a></li>
						<li><a href="jdinfolist.jsp">景点列表</a></li>
						<li><a href="hotellist.jsp">酒店列表</a></li>
						<li><a href="yjinfolist.jsp">游记管理</a></li>
						<li><a href="chatlist.jsp">留言管理</a></li>
                    </ul>
                </li>
            </ul>            
         </div>
        <!-- sidebar menu end-->
    </div>
</body>
</html>
