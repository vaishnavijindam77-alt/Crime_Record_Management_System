<html>
	<head>
	<link href="style1.css" rel="stylesheet" type="text/css" />
		<title>Law & Order Automation</title>
		<script language="javascript">
		
		
		function validate(formObj)
		{
		if(formObj.t1.value.length==0)
		{
		alert("Please Enter Victim Name");
		formObj.t1.focus();
		return false;
		}
		if(formObj.t2.value.length==0)
		{
		alert("Please Enter Criminal Name");
		formObj.t2.focus();
		return false;
		}
		
		return true;
		}
		
		</script>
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
				<a href="Investigation.jsp" style="text-decoration: none;color:white">
				Investigation </a>&nbsp; &nbsp;&nbsp;
				<a href="DeleteVictims.jsp" style="text-decoration: none;color:white;font-size: 15">
				Delete Victims </a>&nbsp; &nbsp;&nbsp;
				<a href="ViewOfficers.jsp" style="text-decoration: none;color:white;font-size: 15">
				Online Officers </a>&nbsp; &nbsp;&nbsp;
			<a href="Logout.jsp" style="text-decoration: none;color:white;font-size: 15">
				Logout </a>
		</div>
		<form method="POST" action="InvestigationSearch.jsp" onsubmit="return validate(this);">
		<div style="position: absolute;top:250;left: 245" >
			<table cellspacing="10" >
			<tr>
			<td><font face="Georgia">Victim Name</font></td><td><input type="text" name="t1" /></td><td></td>
			</tr>
			<tr>
			<td><font face="Georgia">Criminal Name</font></td><td><input type="text" name="t2" /></td><td></td>
			</tr>
			
				
			<tr><td colspan="2" align="center"><input type="submit" value="Finish" style="font-family: Georgia;font-size: 18"> </td></tr>
			</table>
		</div>
		</form>
	</body>
</html>
