<%@page import="com.DBCon"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.ResultSet"%>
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
			<a href="Register.jsp"
				style="text-decoration: none;color: black;font-size: 15">Register Cops</a>&nbsp;&nbsp;&nbsp;
			&nbsp; &nbsp; 
			<a href="RegisterStation.jsp"
				style="text-decoration: none;color: black;font-size: 15">Appoint Cops</a>&nbsp;&nbsp;&nbsp;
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
		<div style="position: absolute;top:250;left: 30" >
		<table border="1">
		<tr>
		<th>Complain No</th><th>Complain Date</th><th>Victim Name</th>
		<th>Complain Details</th><th>Incharge Officer</th><th>Address Details</th>
		<th>Contact No</th><th>Email ID</th><th>Delete</th>
		<%
	try{
	Connection con=DBCon.getCon();
	Statement stmt=con.createStatement();
	ResultSet rs=stmt.executeQuery("select * from addvictim");
	while(rs.next()){
		String cno = rs.getString(1);
		String date = rs.getString(2);
		String name = rs.getString(3);
		String complain = rs.getString(4);
		String officer = rs.getString(5);
		String address = rs.getString(6);
		String contact = rs.getString(7);
		String email= rs.getString(8);
			%>
		<tr>
		<td><%=cno%></td>
		<td><%=date%></td>
		<td><%=name%></td>
		<td><%=complain%></td>
		<td><%=officer%></td>
		<td><%=address%></td>
		<td><%=contact%></td>
		<td><%=email%></td>
		<td><a href="VictimDeleted.jsp?t1=<%=cno%>">Click Here</a></td>
		
		<%}}catch(Exception e){
			e.printStackTrace();
		}%>
</body>
</html>