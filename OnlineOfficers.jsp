<%@page import="com.DBCon"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.util.Enumeration"%>
<html>
	<head>
	<link href="style1.css" rel="stylesheet" type="text/css" />
		<title>Law & Order Automation</title>
	</head>
	<body>
		<img src="images/images.jpg"
			style="position: absolute;top:10;left: 30" width="200" height="140"
			alt="homespark.jpg" />
	
		<div
			style="font-family: Georgia;font-size: 38;color: #2B60DE;font-variant: small-caps;position: absolute;left: 240;top:30">
			Law & Order Automation
		</div>
		<div
			style="font-family: Georgia;font-size: 15;position: absolute;top: 70;left: 270;font-style: italic;color: #306EFF">
			Serving those who protect
		</div>
		<div
			style="text-indent: 4px;left: 0;background-color: #1569C7;border: thick;width: 1200;height: 35;position: absolute;top: 180;color: white;font-family: Georgia;font-size: 16;font-variant: small-caps;font-weight: bolder;border-style: double;border-left-style: hidden;border-right-style: hidden; ">
			&nbsp;
			<a href="RegisterStation.jsp"
				style="text-decoration: none;color: black;font-size: 15">Register Station</a>&nbsp;&nbsp;&nbsp;
			&nbsp; &nbsp; 
			<a href="RegisterVictims.jsp" style="text-decoration: none;color:white;font-size: 15">
				Register Victims </a> &nbsp;&nbsp;&nbsp; 
			<a href="FIR.jsp" style="text-decoration: none;color:white;font-size: 15">FIR</a>
			&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;
			<a href="Chargesheet.jsp" style="text-decoration: none;color:white;font-size: 15">
				Chargesheet </a>&nbsp; &nbsp;&nbsp;
				<a href="Investigation.jsp" style="text-decoration: none;color:white;font-size: 15">
				Investigation </a>&nbsp; &nbsp;&nbsp;
				<a href="DeleteVictims.jsp" style="text-decoration: none;color:white;font-size: 15">
				Delete Victims </a>&nbsp; &nbsp;&nbsp;
				<a href="ViewOfficers.jsp" style="text-decoration: none;color:white;font-size: 15">
				Online Officers </a>&nbsp; &nbsp;&nbsp;
			<a href="Logout.jsp" style="text-decoration: none;color:white;font-size: 15">
				Logout </a>
		</div>
	<div
			style="text-indent: 4px;left: 10;background-color: #1569C7;border: thick;width: 250;height: 155;position: absolute;top: 250;color: white;font-family: Georgia;font-size: 16;font-variant: small-caps;font-weight: bolder;border-style: double;border-left-style: hidden;border-right-style: hidden; "><br>
		<a href="OnlineOfficers.jsp" style="text-decoration: none;color:white">
				View Online Officers </a><br><br>
				<a href="ViewFir.jsp" style="text-decoration: none;color:white">
				View FIR Details </a><br><br>
				<a href="ViewChargesheet.jsp" style="text-decoration: none;color:white">
				View Chargesheet Details </a><br><br>
				<a href="ViewVictims.jsp" style="text-decoration: none;color:white">
				View Victims Details </a><br><br>
</div>
	<div style="position: absolute;top:420;left: 30" >
		<table border="1">
		<tr>
		<th>Police Station Name</th><th>Area Name</th><th>Officer Name</th>
		<th>Designation</th><th>Contact No</th><th>Email ID</th>
		<th>Username</th><th>Password</th>
		<%
	try{
	Connection con=DBCon.getCon();
	Enumeration e=session.getAttributeNames();
	while(e.hasMoreElements()){
		String name =(String) session.getAttribute(e.nextElement().toString().trim());
		Statement stmt=con.createStatement();
		ResultSet rs=stmt.executeQuery("select * from register where user='"+name+"'");
		while(rs.next()){
			String s1 = rs.getString(1);
			String s2 = rs.getString(2);
			String s3 = rs.getString(3);
			String s4 = rs.getString(4);
			String s5 = rs.getString(5);
			String s6 = rs.getString(6);
			String s7 = rs.getString(7);
			String s8= rs.getString(8);
				%>
		<tr>
		<td><%=s1%></td>
		<td><%=s2%></td>
		<td><%=s3%></td>
		<td><%=s4%></td>
		<td><%=s5%></td>
		<td><%=s6%></td>
		<td><%=s7%></td>
		<td><%=s8%></td>
		
		
		<%}}}catch(Exception e){
			e.printStackTrace();
		}%>
</body>
</html>