<%@page import="com.DBCon"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.ResultSet"%>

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
		alert("Please Enter Contact No");
		formObj.t2.focus();
		return false;
		}
		if(formObj.t3.value.length==0)
		{
		alert("Please Enter Complain No");
		formObj.t3.focus();
		return false;
		}
		if(formObj.t4.value.length==0)
		{
		alert("Please Enter Complain Details");
		formObj.t4.focus();
		return false;
		}
		if(formObj.t5.value.length==0)
		{
		alert("Please Enter Complain Date");
		formObj.t5.focus();
		return false;
		}
		if(formObj.t6.value.length==0)
		{
		alert("Please Enter Officer Incharge");
		formObj.t6.focus();
		return false;
		}
		if(formObj.t7.value.length==0)
		{
		alert("Please Enter Criminal Details");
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
		<%!
		boolean flag=false;
		String vname,date,complain,contact,officer,name;
		int cno;
		%>
		<%
try{
	name=request.getParameter("t1");
	Connection con=DBCon.getCon();
	Statement stmt=con.createStatement();
	ResultSet rs=stmt.executeQuery("select complain_no,complain_date,complain,incharge_name,contact from addvictim where victim_name='"+name+"'");
	while(rs.next()){
		cno = rs.getInt(1);
		date = rs.getDate(2).toString();
		complain = rs.getString(3);
		officer=rs.getString(4);
		contact=rs.getString(5);
		flag=true;
	}
	if(flag){
	%>


		<form method="POST" action="addfir" onsubmit="return validate(this);">
		<div style="position: absolute;top:250;left: 245" >
			<table cellspacing="10" >
			<tr>
			<td><font face="Georgia">Victim Name</font></td><td><input type="text" name="t1" value="<%=name%>"/></td><td></td>
			</tr>
			<tr>
			<td><font face="Georgia">Contact No</font></td><td><input type="text" name="t2" value="<%=contact%>"/></td><td></td>
			</tr>
			<tr>
			<td><font face="Georgia">Complain No</font></td><td><input type="text" name="t3" value="<%=cno%>"/></td><td></td>
			</tr>
			
			<tr>
			<td><font face="Georgia">Complain</font></td><td><input type="text" name="t4" value="<%=complain%>"/></td><td></td>
			</tr>	

			<tr>
			<td><font face="Georgia">Complain Date</font></td><td><input type="text" name="t5" value="<%=date%>"/></td><td></td>
			</tr>

			<tr>
			<td><font face="Georgia">Officer Incharge</font></td><td><input type="text" name="t6" value="<%=officer%>"/></td><td></td>
			</tr>

			<tr>
			<td><font face="Georgia">Criminal Details</font></td><td><textarea cols="30" rows="5" name="t7" ></textarea></td><td></td>
			</tr>

			<tr><td colspan="2" align="center"><input type="submit" value="Register FIR" style="font-family: Georgia;font-size: 18"> </td></tr>
			</table>
		</div>
		</form>
		<%}else{
				response.sendRedirect("AdminScreen.jsp?t1=No complain registered with given name");
			}
		}catch(Exception e){
			e.printStackTrace();
		}%>

	</body>
</html>
