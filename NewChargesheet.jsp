<html>
	<head>
	<link href="style1.css" rel="stylesheet" type="text/css" />
		<title>Law & Order Automation</title>
		<script language="javascript">
		function checkEmail(t3) {
if (/^\w+([\.-]?\w+)*@\w+([\.-]?\w+)*(\.\w{2,3})+$/.test(t3)){
return (true)
}
alert("Invalid E-mail Address! Please re-enter.")
return (false);
}
		
		
		function validate(formObj)
		{
		if(formObj.t1.value.length==0)
		{
		alert("Please Enter Criminal Name");
		formObj.t1.focus();
		return false;
		}
		
		
		if(formObj.t2.value.length==0)
		{
		alert("Please Enter Crime Commited");
		formObj.t2.focus();
		return false;
		}
		
		
		if(formObj.t3.value.length==0){
			alert("Please enter Previous Crime Details");
			formObj.t3.focus();
			return false;
		}





if(formObj.t4.value.length==0){
alert("Please enter Station Address");
formObj.t4.focus();
return false;
}
if(formObj.t5.value.length==0){
alert("Please enter age");
formObj.t5.focus();
return false;
}
if(formObj.t6.value.length==0){
alert("Please enter contact no");
formObj.t6.focus();
return false;
}
if(formObj.t7.value.length==0){
alert("Please enter incharge name");
formObj.t7.focus();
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
			<a href="NewVictim.jsp"
				style="text-decoration: none;color: black;font-size: 15">Victim Details</a>&nbsp;&nbsp;&nbsp;
			
			<a href="NewInvestigation.jsp" style="text-decoration: none;color:white;font-size: 15">
				Investigation Details </a> &nbsp;&nbsp;&nbsp; 
			<a href="Witness.jsp" style="text-decoration: none;color:white;font-size: 15">Witness Details</a>
			&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;
			<a href="NewEvidence.jsp" style="text-decoration: none;color:white;font-size: 15">
				Evidence Details </a>&nbsp; &nbsp;&nbsp;
				<a href="CrimeDetails.jsp" style="text-decoration: none;color:white;font-size: 15">
				Crime Details </a>&nbsp; &nbsp;&nbsp;
				<a href="NewChargesheet.jsp" style="text-decoration: none;color:white;font-size: 15">
				Chargesheet </a>&nbsp; &nbsp;&nbsp;
				
			<a href="Logout.jsp" style="text-decoration: none;color:white;font-size: 15">
				Logout </a>
		</div>
		<form method="POST" action="newchargesheet" onsubmit="return validate(this);">
		<div style="position: absolute;top:250;left: 245" >
			<table cellspacing="10" >
			<tr>
			<td><font face="Georgia">Criminal Name</font></td><td><input type="text" name="t1" /></td><td></td>
			</tr>
			
			<tr>
			<td><font face="Georgia">Crime Commited</font></td><td><input type="text" name="t2"></td>
			</tr>
			<tr>
			<td><font face="Georgia">Previous Crime</font> </td><td><input type="text" name="t3"></td>
			</tr>
			<tr>
			<td><font face="Georgia">Address</font> </td><td><textarea cols="30" rows="5" name="t4"></textarea></td>
			</tr>
			<tr>
			<td><font face="Georgia">Age</font> </td><td><input type="text" name="t5"></td>
			</tr>

				<tr>
			<td><font face="Georgia">Contact No</font> </td><td><input type="text" name="t6"></td>
			</tr>

				<tr>
			<td><font face="Georgia">Incharge Name</font> </td><td><input type="text" name="t7"></td>
			</tr>
			
				
			<tr><td colspan="2" align="center"><input type="submit" value="Finish" style="font-family: Georgia;font-size: 18"> </td></tr>
			</table>
		</div>
		</form>
	</body>
</html>
