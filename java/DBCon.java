package com;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Calendar;
import java.sql.Statement;
public class DBCon{
    private static Connection con;
public static Connection getCon()throws Exception {
    Class.forName("com.mysql.jdbc.Driver");
    con = DriverManager.getConnection("jdbc:mysql://localhost/crime","root","root");
    return con;
}
public static int saveCitizen(String cname,String age,String contact,String mail,String address,String apply,byte[] proof){
	int index=0;
	try{
		PreparedStatement stat = getCon().prepareStatement("insert into citizen values(?,?,?,?,?,?,?,?)");
		stat.setString(1,cname);
		stat.setString(2,age);
		stat.setString(3,contact);
		stat.setString(4,mail);
		stat.setString(5,address);
		stat.setString(6,apply);
		stat.setBytes(7,proof);
		stat.setString(8,"none");
		index = stat.executeUpdate();
	}catch(Exception e){
		e.printStackTrace();
	}
	return index;
}
public static String addCrime(String[] input)throws Exception{
    String msg="no";
    int no=0;
	java.util.Date dd=new java.util.Date();
	java.sql.Date d1=new java.sql.Date(dd.getTime());
    con = getCon();
    Statement stmt=con.createStatement();
    ResultSet rs=stmt.executeQuery("select count(*) from crime");
   while(rs.next()){
	   no = rs.getInt(1);        
   }
  
    PreparedStatement stat=con.prepareStatement("insert into crime values(?,?,?,?,?)");
	stat.setInt(1,(no+1));
	stat.setDate(2,d1);
    stat.setString(3,input[0]);
    stat.setString(4,input[1]);
    stat.setString(5,input[2]);
   	int i=stat.executeUpdate();
    if(i > 0)
        msg = "Completed";
   
    return msg;
}
public static String addWitness(String[] input)throws Exception{
    String msg="no";
    int no=0;
	java.util.Date dd=new java.util.Date();
	java.sql.Date d1=new java.sql.Date(dd.getTime());
    con = getCon();
    Statement stmt=con.createStatement();
    ResultSet rs=stmt.executeQuery("select count(*) from addwitness");
   while(rs.next()){
	   no = rs.getInt(1);        
   }
  
    PreparedStatement stat=con.prepareStatement("insert into addwitness values(?,?,?,?,?,?,?,?,?)");
	stat.setInt(1,(no+1));
	stat.setDate(2,d1);
    stat.setString(3,input[0]);
    stat.setString(4,input[1]);
    stat.setString(5,input[2]);
    stat.setString(6,input[3]);
    stat.setDate(7,java.sql.Date.valueOf(input[4]));
	stat.setString(8,input[5]);
	stat.setString(9,input[6]);
	int i=stat.executeUpdate();
    if(i > 0)
        msg = "Completed";
   
    return msg;
}
public static String addEvidence(String[] input)throws Exception{
    String msg="no";
    int no=0;
	java.util.Date dd=new java.util.Date();
	java.sql.Date d1=new java.sql.Date(dd.getTime());
    con = getCon();
    Statement stmt=con.createStatement();
    ResultSet rs=stmt.executeQuery("select count(*) from evidence");
   while(rs.next()){
	   no = rs.getInt(1);        
   }
  
    PreparedStatement stat=con.prepareStatement("insert into evidence values(?,?,?,?,?,?,?,?,?,?,?,?)");
	stat.setInt(1,(no+1));
	stat.setDate(2,d1);
    stat.setString(3,input[0]);
    stat.setString(4,input[1]);
    stat.setDate(5,java.sql.Date.valueOf(input[2]));
    stat.setString(6,input[3]);
    stat.setString(7,input[4]);
	stat.setString(8,input[5]);
	stat.setString(9,input[6]);
	stat.setDate(10,java.sql.Date.valueOf(input[7]));
	stat.setString(11,input[8]);
	stat.setString(12,input[9]);
	int i=stat.executeUpdate();
    if(i > 0)
        msg = "Completed";
   
    return msg;
}
public static String addInvestigation(String[] input)throws Exception{
    String msg="no";
    int no=0;
	java.util.Date dd=new java.util.Date();
	java.sql.Date d1=new java.sql.Date(dd.getTime());
    con = getCon();
    Statement stmt=con.createStatement();
    ResultSet rs=stmt.executeQuery("select count(*) from investigation");
   while(rs.next()){
	   no = rs.getInt(1);        
   }
  
    PreparedStatement stat=con.prepareStatement("insert into investigation values(?,?,?,?,?,?,?,?,?,?,?,?)");
	stat.setInt(1,(no+1));
	stat.setDate(2,d1);
    stat.setString(3,input[0]);
    stat.setString(4,input[1]);
    stat.setDate(5,java.sql.Date.valueOf(input[2]));
    stat.setString(6,input[3]);
    stat.setString(7,input[4]);
	stat.setString(8,input[5]);
	stat.setString(9,input[6]);
	stat.setDate(10,java.sql.Date.valueOf(input[7]));
	stat.setString(11,input[8]);
	stat.setString(12,input[9]);
	int i=stat.executeUpdate();
    if(i > 0)
        msg = "Completed";
   
    return msg;
}
public static String addChargesheet(String[] input)throws Exception{
    String msg="no";
    int no=0;
	java.util.Date dd=new java.util.Date();
	java.sql.Date d1=new java.sql.Date(dd.getTime());
    con = getCon();
    Statement stmt=con.createStatement();
    ResultSet rs=stmt.executeQuery("select count(*) from chargesheet");
   while(rs.next()){
	   no = rs.getInt(1);        
   }
  
    PreparedStatement stat=con.prepareStatement("insert into chargesheet values(?,?,?,?,?,?,?,?,?)");
	stat.setInt(1,(no+1));
	stat.setDate(2,d1);
    stat.setString(3,input[0]);
    stat.setString(4,input[1]);
    stat.setString(5,input[2]);
    stat.setString(6,input[3]);
    stat.setString(7,input[4]);
	stat.setString(8,input[5]);
	stat.setString(9,input[6]);
	int i=stat.executeUpdate();
    if(i > 0)
        msg = "Completed";
   
    return msg;
}
public static String addFir(String[] input)throws Exception{
    String msg="no";
    int no=0;
	java.util.Date dd=new java.util.Date();
	java.sql.Date d1=new java.sql.Date(dd.getTime());
    con = getCon();
    Statement stmt=con.createStatement();
    ResultSet rs=stmt.executeQuery("select count(*) from addfir");
   while(rs.next()){
	   no = rs.getInt(1);        
   }
  
    PreparedStatement stat=con.prepareStatement("insert into addfir values(?,?,?,?,?,?,?,?,?)");
	stat.setInt(1,(no+1));
	stat.setDate(2,d1);
    stat.setString(3,input[0]);
    stat.setString(4,input[1]);
    stat.setString(5,input[2]);
    stat.setString(6,input[3]);
    stat.setDate(7,java.sql.Date.valueOf(input[4]));
	stat.setString(8,input[5]);
	stat.setString(9,input[6]);
	int i=stat.executeUpdate();
    if(i > 0)
        msg = "Completed";
   
    return msg;
}
public static String addVictim(String[] input)throws Exception{
    String msg="no";
    int no=0;
	java.util.Date dd=new java.util.Date();
	java.sql.Date d1=new java.sql.Date(dd.getTime());
    con = getCon();
    Statement stmt=con.createStatement();
    ResultSet rs=stmt.executeQuery("select count(*) from addvictim");
   while(rs.next()){
	   no = rs.getInt(1);        
   }
  
    PreparedStatement stat=con.prepareStatement("insert into addvictim values(?,?,?,?,?,?,?,?)");
	stat.setInt(1,(no+1));
	stat.setDate(2,d1);
    stat.setString(3,input[0]);
    stat.setString(4,input[1]);
    stat.setString(5,input[2]);
    stat.setString(6,input[3]);
    stat.setString(7,input[4]);
	stat.setString(8,input[5]);
	int i=stat.executeUpdate();
    if(i > 0)
        msg = "Completed";
   
    return msg;
}
public static String addStation(String[] input)throws Exception{
    String msg="no";
    boolean flag=false;
    boolean flag1=false;
    con = getCon();
    Statement stmt=con.createStatement();
    ResultSet rs=stmt.executeQuery("select station_name from addstation where station_name='"+input[0]+"'");
    if(rs.next()){
        flag=true;
        msg = "Station already added";
    }
    stmt=con.createStatement();
    rs=stmt.executeQuery("select area from addstation where area='"+input[1]+"'");
    if(rs.next()){
        flag1=true;
        msg = "Station already exist for given area";
    }
    if(!flag && !flag1){
    PreparedStatement stat=con.prepareStatement("insert into addstation values(?,?,?,?,?,?)");
    stat.setString(1,input[0]);
    stat.setString(2,input[1]);
    stat.setString(3,input[2]);
    stat.setString(4,input[3]);
    stat.setString(5,input[4]);
	stat.setString(6,input[5]);
	int i=stat.executeUpdate();
    if(i > 0)
        msg = "Completed";
    }
    return msg;
}
public static String register(String[] input)throws Exception{
    String msg="no";
    boolean flag=false;
    boolean flag1=false;
    con = getCon();
    Statement stmt=con.createStatement();
    ResultSet rs=stmt.executeQuery("select user from register where user='"+input[0]+"'");
    if(rs.next()){
        flag=true;
        msg = "Username already exist";
    }
    stmt=con.createStatement();
    rs=stmt.executeQuery("select pass from register where pass='"+input[1]+"'");
    if(rs.next()){
        flag1=true;
        msg = "Password already exist";
    }
    if(!flag && !flag1){
    PreparedStatement stat=con.prepareStatement("insert into register values(?,?,?,?,?,?,?,?)");
    stat.setString(1,input[0]);
    stat.setString(2,input[1]);
    stat.setString(3,input[2]);
    stat.setString(4,input[3]);
    stat.setString(5,input[4]);
	stat.setString(6,input[5]);
	stat.setString(7,input[6]);
	stat.setString(8,input[7]);
	int i=stat.executeUpdate();
    if(i > 0)
        msg = "Registration completed";
    }
    return msg;
}
public static String login(String input[])throws Exception{
    String msg="invalid login";
    con = getCon();
    Statement stmt=con.createStatement();
    ResultSet rs=stmt.executeQuery("select user,pass from register where user='"+input[0]+"' && pass='"+input[1]+"'");
    if(rs.next()){
        msg = "valid login";
    }
    System.out.println(msg);
    return msg;
}

}
