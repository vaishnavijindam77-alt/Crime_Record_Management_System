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
		alert("Please Enter Complain No");
		formObj.t2.focus();
		return false;
		}
		if(formObj.t3.value.length==0)
		{
		alert("Please Enter Complain Date");
		formObj.t3.focus();
		return false;
		}
		if(formObj.t4.value.length==0)
		{
		alert("Please Enter Complain");
		formObj.t4.focus();
		return false;
		}
		if(formObj.t5.value.length==0)
		{
		alert("Please Enter Officer Incharge");
		formObj.t5.focus();
		return false;
		}
		if(formObj.t6.value.length==0)
		{
		alert("Please Enter Criminal Name");
		formObj.t6.focus();
		return false;
		}
		if(formObj.t7.value.length==0)
		{
		alert("Please Enter Chargesheet no");
		formObj.t7.focus();
		return false;
		}
		if(formObj.t8.value.length==0)
		{
		alert("Please Enter Chargesheet Date");
		formObj.t8.focus();
		return false;
		}
		if(formObj.t9.value.length==0)
		{
		alert("Please Enter Comitted Crime");
		formObj.t9.focus();
		return false;
		}
		if(formObj.t10.value.length==0)
		{
		alert("Please Enter Investigation Details");
		formObj.t10.focus();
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
		String cname,vname,date,complain,contact,officer,name;
		int cno,cno1;
		String chargesheet_date,crime;
		boolean flag1=false;
		%>
		<%
try{
	vname=request.getParameter("t1");
	cname=request.getParameter("t2");
	Connection con=DBCon.getCon();
	Statement stmt=con.createStatement();
	ResultSet rs=stmt.executeQuery("select complain_no,complain_date,complain,incharge_name from addvictim where victim_name='"+vname+"'");
	while(rs.next()){
		cno = rs.getInt(1);
		date = rs.getDate(2).toString();
		complain = rs.getString(3);
		officer=rs.getString(4);
		flag=true;
	}
	stmt=con.createStatement();
	rs=stmt.executeQuery("select chargesheet_no,chargesheet_date,crime from chargesheet where criminal_name='"+cname+"'");
	while(rs.next()){
		cno1 = rs.getInt(1);
		chargesheet_date = rs.getDate(2).toString();
		crime = rs.getString(3);
		flag1=true;
	}
	if(flag && flag1){
	%>


		<form method="POST" action="investigation" onsubmit="return validate(this);">
		<div style="position: absolute;top:250;left: 245" >
			<table cellspacing="10" >
			<tr>
			<td><font face="Georgia">Victim Name</font></td><td><input type="text" name="t1" value="<%=vname%>"/></td><td></td>
			</tr>
			<tr>
			<td><font face="Georgia">Complain No</font></td><td><input type="text" name="t2" value="<%=cno%>"/></td><td></td>
			</tr>
			<tr>
			<td><font face="Georgia">Complain Date</font></td><td><input type="text" name="t3" value="<%=date%>"/></td><td></td>
			</tr>
			
			<tr>
			<td><font face="Georgia">Complain</font></td><td><input type="text" name="t4" value="<%=complain%>"/></td><td></td>
			</tr>	

			<tr>
			<td><font face="Georgia">Officer Incharge</font></td><td><input type="text" name="t5" value="<%=officer%>"/></td><td></td>
			</tr>

			<tr>
			<td><font face="Georgia">Criminal Name</font></td><td><input type="text" name="t6" value="<%=cname%>"/></td><td></td>
			</tr>

			<tr>
			<td><font face="Georgia">Chargesheet No</font></td><td><input type="text" name="t7" value="<%=cno1%>"/></td><td></td>
			</tr>

			<tr>
			<td><font face="Georgia">Chargesheet Date</font></td><td><input type="text" name="t8" value="<%=chargesheet_date%>"/></td><td></td>
			</tr>
			
			<tr>
			<td><font face="Georgia">Comitted Crime </font></td><td><input type="text" name="t9" value="<%=crime%>"/></td><td></td>
			</tr>

			<tr>
			<td><font face="Georgia">Investigation Details</font></td><td><textarea cols="30" rows="5" name="t10" ></textarea></td><td></td>
			</tr>

			<tr><td colspan="2" align="center"><input type="submit" value="Finish" style="font-family: Georgia;font-size: 18"> </td></tr>
			</table>
		</div>
		</form>
		<%
			flag=false;
			flag1=false;
			}else{
				response.sendRedirect("AdminScreen.jsp?t1=No complain or case registered with given names");
			}
			flag=false;
			flag1=false;
		}catch(Exception e){
			e.printStackTrace();
		}%>

	</body>
</html>
