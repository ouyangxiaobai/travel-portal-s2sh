# 旅游网站前台与后台

[99源码网 · 项目介绍](https://ym.maptoface.com/archives/50736) · [GitHub](https://github.com/ouyangxiaobai/travel-portal-s2sh) · [Gitee](https://gitee.com/asdfasdasdfe/travel-portal-s2sh)

网站以景点和酒店信息为核心，访客从列表进入详情，后台负责维护站点展示、资讯和业务资料。

## 原项目运行截图

以下界面来自项目的运行记录，初始化空库后需另行准备本地测试数据。

### 旅游首页

![旅游首页](docs/1.png)

### 景点浏览

![景点浏览](docs/2.png)

### 后台概览

![后台概览](docs/3.png)

### 站点图片维护

![站点图片维护](docs/4.png)

## 初始化数据库

[SQL 脚本](schema.sql) 包含 18 张表的结构。请从仓库根目录启动 MySQL 客户端，使用独立的空库。

~~~sql
CREATE DATABASE soochowtrtravelwebsite_db CHARACTER SET utf8mb4;
USE soochowtrtravelwebsite_db;
SOURCE schema.sql;
~~~

## 部署应用

将项目导入为动态 Web 工程，添加 src 到构建路径，将 WebContent 设为 Web 根目录。在 [Spring 配置](WebContent/WEB-INF/applicationContext.xml) 设置本地数据源。邮件配置已清空，如需联调请在本地配置 [邮件常量](src/com/joyce/mail/bean/MailConstant.java)。管理入口为 /soochowtrtravelwebsite/admin/login.jsp。

建议使用隔离的 JDK 8、Tomcat 8.5 和 MySQL 5.7 环境。按文末清单补齐有权使用的依赖，将业务依赖放入 WEB-INF/lib。Servlet 和 JSP API 由容器提供。

若 Tomcat 使用 8080 端口，部署上下文设为 `/soochowtrtravelwebsite`，访问 `http://localhost:8080/soochowtrtravelwebsite/`。请勿将本机数据库口令提交到仓库。

## 功能检查

使用 sysuser 的本地测试账号录入景点和酒店，对照 jdinfo、hotelinfo 与前台列表，再检查站点图片是否可访问。

## 原工程依赖清单

下列文件名从原工程提取，仅用于定位依赖，不包含二进制文件。旧工程可能同时保留同一组件的多个版本，部署前请核对兼容性。

~~~text
FCKeditor-2.3.jar
antlr-2.7.6rc1.jar
asm-attrs.jar
asm.jar
c3p0-0.9.0.jar
c3p0-0.9.1.1.jar
cglib-2.1.3.jar
commons-attributes-api.jar
commons-attributes-compiler.jar
commons-beanutils.jar
commons-collections-2.1.1.jar
commons-collections-3.2.jar
commons-dbcp.jar
commons-fileupload-1.2.1.jar
commons-ii.jar
commons-io-1.3.2.jar
commons-io-1.4.jar
commons-lang.jar
commons-logging-1.0.4.jar
commons-pool-1.2.jar
connector.jar
cos.jar
dom4j-1.6.1.jar
dwr.jar
ehcache-1.2.4.jar
ezmorph-1.0.jar
fckeditor-java-core-2.4.1.jar
freemarker-2.3.8.jar
freemarker.jar
gson-2.3.1.jar
hibernate3.jar
jakarta-oro-2.0.8.jar
java-core-2.4.1.jar
javaee.jar
javax.mail.jar
jcommon-1.0.14.jar
jdbc2_0-stdext.jar
jdo2-api.jar
jotm.jar
json-lib-2.2.2-jdk15.jar
json.jar
json_simple-1.1.jar
jspsmartupload.jar
jstl-1.2.jar
jta.jar
liuliu.jar
log4j-1.2.13.jar
log4j-1.2.14.jar
msbase.jar
mssqlserver.jar
msutil.jar
mysql-connector-java-8.0.11.jar
ognl-2.6.11.jar
oro-2.0.8.jar
oscache-2.1.jar
persistence.jar
proxool-0.8.3.jar
slf4j-api-1.5.2.jar
slf4j-simple-1.5.2.jar
spring-beans.jar
spring-context.jar
spring-core.jar
spring-dao.jar
spring-hibernate3.jar
spring-jdbc.jar
spring-struts.jar
spring-tomcat-weaver.jar
spring-web.jar
spring-webmvc.jar
spring.jar
struts2-core-2.0.9.jar
struts2-spring-plugin-2.0.9.jar
wsdl4j-1.5.1.jar
xapool.jar
xml-apis.jar
xwork-2.0.4.jar
~~~

## 许可与验证范围

自有代码采用 [MIT](LICENSE) 许可，第三方声明与许可保留。安装步骤根据源码和原目录整理，未完成部署测试。旧版框架仅建议在隔离的本地环境中使用。
