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
		<div style="font-family: Georgia;position: absolute;left: 350;font-size: 22;color: #2B60DE;top: 280">
		
		 <%
	 String data=request.getParameter("t1");
	 if(data!=null){
		 out.println("<center>"+data+"</center>");
	 }
	 %>
</div>
	</body>
</html>
