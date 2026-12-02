<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
     <%@ page import="java.sql.Connection"%>
    <%@ page import="java.sql.PreparedStatement"%>
     <%@ page import="java.sql.DriverManager"%>
     <%@ page import="java.sql.ResultSet"%>
	 <%@ page import="com.DBCon"%>
     
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Law & Order Automation</title>
</head>
<body>
<%!
byte b[];
%>
<%

String name = request.getParameter("t1").toString();
Connection conn = DBCon.getCon(); 
PreparedStatement stmt=conn.prepareStatement("select proof from citizen where citizen_name=?");
stmt.setString(1,name);
ResultSet rs=stmt.executeQuery();
while(rs.next()){
	b = rs.getBytes(1);
	}
	rs.close();stmt.close();conn.close();
	response.setContentType("image/jpg");
	java.io.OutputStream os=response.getOutputStream();
	os.write(b);
	os.flush();
	os.close();
	out.println("<br><br><a href=ViewCitizenRequest.jsp>back</a>");
	%>
	</body>
	</html>
	
	
	