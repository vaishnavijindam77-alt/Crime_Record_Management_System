import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.Statement;
import java.sql.ResultSet;
import com.DBCon;

public class Register extends HttpServlet {
public void doPost(HttpServletRequest request, HttpServletResponse response)	throws ServletException, IOException {
	response.setContentType("text/html");
	PrintWriter out = response.getWriter();
	try{
	String psname=request.getParameter("t1").trim();
	String area=request.getParameter("t2").trim();
	String officer=request.getParameter("t3").trim();
	String designation=request.getParameter("t4").trim();
	String contact=request.getParameter("t5").trim();
    String mail=request.getParameter("t6").trim();
	String user=request.getParameter("t7").trim();
	String pass=request.getParameter("t8").trim();
    String input[]={psname,area,officer,designation,contact,mail,user,pass};
	String register = DBCon.register(input);
	if(register.equals("Registration completed")){
		response.sendRedirect("Login.jsp?t1=Registration Successful you can Login now");
	}else{
			RequestDispatcher rd=request.getRequestDispatcher("Register.jsp?t1= "+register);
			rd.forward(request, response);
		}
		
		}catch(Exception e){
		e.printStackTrace();
	}
	}

}
