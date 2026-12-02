<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
     <%@ page import="java.sql.Connection"%>
    <%@ page import="java.sql.PreparedStatement"%>
     <%@ page import="java.sql.DriverManager"%>
     <%@ page import="java.sql.ResultSet"%>
	 <%@ page import="com.DBCon,com.SmsLane"%>
	 
     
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

String status = request.getParameter("t1").toString();
String name = request.getParameter("t2").toString();
String number = request.getParameter("t3").toString();
Connection conn = DBCon.getCon(); 
PreparedStatement stmt=conn.prepareStatement("update citizen set status=? where citizen_name=?");
stmt.setString(1,status);
stmt.setString(2,name);
int i=stmt.executeUpdate();
if(i > 0){
	SmsLane.SMSSender("kaleem965", "meelak", "91"+number, "Your Request "+status, "WebSMS", "0");        
	response.sendRedirect("ViewCitizenRequest.jsp");
}
%>
	</body>
	</html>
	
	
	