<html>
	<head>
	<link href="style1.css" rel="stylesheet" type="text/css" />
		<title>Law & Order Automation</title>
	<script language="javascript">
	function validate(formObj)
	{
	if(formObj.t1.value.length==0)
	{
	alert("Please Enter Citizen ID");
	formObj.t1.focus();
	return false;
	}
	if(formObj.t2.value.length==0)
	{
	alert("Please Enter age");
	formObj.t2.focus();
	return false;
	}
	if(formObj.t3.value.length==0)
	{
	alert("Please Enter Contact No");
	formObj.t3.focus();
	return false;
	}
	if(formObj.t4.value.length==0)
	{
	alert("Please Enter Mail ID");
	formObj.t4.focus();
	return false;
	}
	if(formObj.t5.value.length==0)
	{
	alert("Please Enter Address");
	formObj.t5.focus();
	return false;
	}
	if(formObj.t7.value.length==0)
	{
	alert("Please upload id proof");
	formObj.t7.focus();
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
		<div style="position: absolute;top:250;left: 385">
		 <%
	 String data=request.getParameter("t1");
	 if(data!=null){
		 out.println("<center><h3>"+data+"</h3></center>");
	 }
	 %>
	 </div>
	<div style="position: absolute;top:300;left: 485">
			<form method="post" action="./CitizenRegister" enctype="multipart/form-data" onsubmit="return validate(this);">
			<fieldset style="width: 460px;border-color: #2B60DE">
			
			<table>
			<tr><td colspan="2" align="center" style="font-family: Georgia;font-size: 22;color: #2B60DE;">
			Citizen Registration Form   
     		</td></tr>
			<tr><td style="font-family: Georgia;font-size: 17">Citizen Name</td><td><input type="text"name="t1" style="background-color: #1569C7;color: white;font-family: Georgia"></td></tr>
			<tr><td style="font-family: Georgia;font-size: 17">Age</td><td><input type="text"name="t2" style="background-color: #1569C7;color: white;font-family: Georgia"></td></tr>

			<tr><td style="font-family: Georgia;font-size: 17">Contact No</td><td><input type="text"name="t3" style="background-color: #1569C7;color: white;font-family: Georgia"></td></tr>

			<tr><td style="font-family: Georgia;font-size: 17">Mail id</td><td><input type="text"name="t4" style="background-color: #1569C7;color: white;font-family: Georgia"></td></tr>

			<tr><td style="font-family: Georgia;font-size: 17">Address</td><td><input type="textarea"name="t5" cols="20" rows="5" style="background-color: #1569C7;color: white;font-family: Georgia"></textarea></td></tr>

			<tr><td style="font-family: Georgia;font-size: 17">Applying For</td><td><select name="t6" style="background-color: #1569C7;color: white;font-family: Georgia">
			<option value="Arm License">Arm License</option>
			<option value="Loud Speaker">Loud Speaker</option>
			<option value="Mass Meeting">Mass Meeting</option>
			<option value="Browsing">Browsing</option>
			<option value="Hotel">Hotel</option>
			</select>
			</td></tr>
			
			<tr><td style="font-family: Georgia;font-size: 17">Upload ID Proof</td><td><input type="file"name="t7" style="background-color: #1569C7;color: white;font-family: Georgia"></td></tr>

			<tr><td colspan="2" align="center"><input type="submit" value="Upload" style="font-family: Georgia;font-size: 18;font-variant: small-caps"></td></tr>
			</table>
			
			</fieldset>
			</form>
		</div>
		<br>

		
	</body>
</html>
