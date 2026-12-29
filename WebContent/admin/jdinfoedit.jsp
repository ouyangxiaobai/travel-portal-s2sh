<%@ page language="java" import="java.util.*" pageEncoding="UTF-8"%>
<%@page import="com.model.Protype"%>
<%@page import="com.dao.CommonDAO"%>
<%@page import="com.util.Info"%>
<%@page import="com.model.Jdinfo"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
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
<script type="text/javascript" src="<%=path %>/layer/layer.js"></script>
<script type="text/javascript" src="<%=path %>/admin/js/popup.js"></script>
<script charset="utf-8" src="/soochowtrtravelwebsite/kindeditor/kindeditor.js"></script>
	<script charset="utf-8" src="/soochowtrtravelwebsite/kindeditor/lang/zh-CN.js"></script>
	<script>
	        KindEditor.ready(function(K) {
	                window.editor = K.create('#editor_id');
	        });
	</script>
	<script>

KindEditor.ready(function(K) {

K.create('textarea[name="note"]', {

uploadJson : '/soochowtrtravelwebsite/kindeditor/jsp/upload_json.jsp',

fileManagerJson : '/soochowtrtravelwebsite/kindeditor/jsp/file_manager_json.jsp',

allowFileManager : true,

allowImageUpload : true, 

autoHeightMode : true,

afterCreate : function() {this.loadPlugin('autoheight');},

afterBlur : function(){ this.sync(); }  //Kindeditor下获取文本框信息

});

});

</script>
</head>
<body>
<% 
CommonDAO dao = (CommonDAO)Info.getDao(request,"CommonDAO");
ArrayList<Protype> fprotypelist = (ArrayList<Protype>)dao.findByHql(" from Protype where delstatus='0' and fatherid='0'"); 
String id = request.getParameter("id");
Jdinfo jd = (Jdinfo)dao.findById(id,"Jdinfo");
ArrayList<Protype> sprotypelist = (ArrayList<Protype>)dao.findByHql(" from Protype where  fatherid='"+jd.getFid()+"' "); 
%>
<section id="container">
<!--header start-->
<header class="header fixed-top clearfix">
<!--logo start-->
<!--logo end-->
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
	<div class="form-w3layouts">
        <!-- page start-->
        <!-- page start-->
        <div class="row">
            <div class="col-lg-12" style="min-height: 384px;">
                    <section class="panel">
                        <header class="panel-heading">
                           	 编辑
                        </header>
                        <div class="panel-body">
                            <div class="position-center">
                                <form role="form"  method="post"  action="<%=path %>/admin/jdinfoEdit.action?id=<%=id %>">
                                
                                <div class="form-group">
                                <label for="exampleInputEmail1" style="font-size:12px;">景点名称</label>
                                <input type="text" class="form-control" name="jdname" id="jdname" value="<%=jd.getJdname() %>"  placeholder="景点名称" required oninvalid="setCustomValidity('请输入景点名称')" oninput="setCustomValidity('');">
                                </div>
                                
                                <div class="form-group">
                                <label for="exampleInputEmail1" style="font-size:12px;">市</label>
                                <select name="fid" id="fid" onChange="Change_Select()" required class="form-control">
							  	<%for(Protype fprotype:fprotypelist){%>
					    		<option value="<%=fprotype.getId() %>" <%if(jd.getFid().equals(fprotype.getId().toString())){out.print("selected==selected");}%>><%=fprotype.getTypename() %></option>
					    		<%} %>
							  	</select>
							  	<select name="sid" id="sid" required  class="form-control">
							  	 <%
					    		for(Protype sprotype:sprotypelist){%>
					    		<option value="<%=sprotype.getId() %>" <%if(jd.getSid().equals(sprotype.getId().toString())){out.print("selected==selected");} %>><%=sprotype.getTypename() %></option>
					    		<%} %>
							  	</select>
                                </div>
                                
                                
                                <div class="form-group">
                                <label for="exampleInputEmail1" style="font-size:12px;">图片</label>
                                <input name='img' type='text'  value="<%=jd.getImg() %>" class="form-control" required  style="width: 300px;width: 610px;" id='url'/>&nbsp;<input type='button' value='上传'  class="layui-input" onClick="up('url')" style="width: 60px;height: 37px;"/>
                                </div>
                                
                                <div class="form-group">
                                <label for="exampleInputEmail1" style="font-size:12px;">景点标签</label>
                                <input type="text" class="form-control" value="<%=jd.getTag() %>" name="tag" id="tag"  placeholder="景点标签" required oninvalid="setCustomValidity('请输入景点标签')" oninput="setCustomValidity('');">
                                </div>
                                
                                <div class="form-group">
                                <label for="exampleInputEmail1" style="font-size:12px;">景点特色</label>
                                <input type="text" class="form-control" value="<%=jd.getTs() %>" name="ts" id="ts"  placeholder="景点特色" required oninvalid="setCustomValidity('请输入景点特色')" oninput="setCustomValidity('');">
                                </div>
                                
                                <div class="form-group">
                                <label for="exampleInputEmail1" style="font-size:12px;">景点描述</label>
                                <textarea id="editor_id" id="note" name="note" style="width:580px;height:400px;" ><%=jd.getNote() %></textarea>
                                </div>
                                
                                
                                <button type="submit" class="btn btn-info">提交</button>
                            </form>
                            </div>

                        </div>
                    </section>

            </div>
            

        <!-- page end-->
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
</body>
<script type="text/javascript">
function up(tt)
{
		    layer.open({
		      type: 2,
		      title: '上传文件',
		      shadeClose: true,
		      shade: false,
		      maxmin: true, //开启最大化最小化按钮
		      area: ['450px', '200px'],
		      content: '/soochowtrtravelwebsite/upload.jsp?Result='+tt
		    });
}


$(function(){
	  var key2 = $("#sid");
	  //var opt = $("#key2 option");
	  $('#fid').change(function(){
      	  $.ajax({
	        	  url:"searchsontype.action?fatherid="+$('#fid').val(),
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
</html>
