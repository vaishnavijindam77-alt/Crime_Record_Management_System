<html>
	<head>
	<link href="style1.css" rel="stylesheet" type="text/css" />
		<title>Law & Order Automation</title>
	<script language="javascript">
	function validate(formObj)
	{
	if(formObj.t1.value.length==0)
	{
	alert("Please Enter User ID");
	formObj.t1.focus();
	return false;
	}
	if(formObj.t2.value.length==0)
	{
	alert("Please Enter Password");
	formObj.t2.focus();
	return false;
	}
	formObj.actionUpdateData.value="update";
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
			style="text-indent: 100px;left: 40;background-color: #1569C7;border: thick;width: 1200;height: 35;position: absolute;top: 180;color: white;font-family: Georgia;font-size: 17;font-variant: small-caps;font-weight: bolder;border-style: double;border-left-style: hidden;border-right-style: hidden; ">
			&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
			<a href="index.jsp"
				style="text-decoration: none;color: black;font-size: 19">Home</a>&nbsp;&nbsp;&nbsp;
			&nbsp; &nbsp; 
			
			<a href="Login.jsp" style="text-decoration: none;color:white;font-size: 19">Login</a>
			&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;
			<a href="Citizen.jsp" style="text-decoration: none;color:white;font-size: 19">Citizens</a>
		</div>
		<div style="position: absolute;top:250;left: 285">
		 <%
	 String data=request.getParameter("t1");
	 if(data!=null){
		 out.println("<center>"+data+"</center>");
	 }
	 %>
	 </div>
	<div style="position: absolute;top:300;left: 485">
			<form method="post" action="./Login" onsubmit="return validate(this);">
			<fieldset style="width: 260px;border-color: #2B60DE">
			
			<table cellspacing="10" >
			<tr><td colspan="2" align="center" style="font-family: Georgia;font-size: 22;color: #2B60DE;">
			Login Form   
     		</td></tr>
			<tr><td style="font-family: Georgia;font-size: 17">User ID</td><td><input type="text"name="t1" style="background-color: #1569C7;color: white;font-family: Georgia"></td></tr>
			<tr><td style="font-family: Georgia;font-size: 17">Password</td><td><input type="password"name="t2" style="background-color: #1569C7;color: white;font-family: Georgia"></td></tr>
			<tr><td colspan="2" align="center"><input type="submit" value="Login" style="font-family: Georgia;font-size: 18;font-variant: small-caps"></td></tr>
			</table>
			
			</fieldset>
			</form>
		</div>
		<br>

		
	</body>
</html>
