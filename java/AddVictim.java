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

public class AddVictim extends HttpServlet {
public void doPost(HttpServletRequest request, HttpServletResponse response)	throws ServletException, IOException {
	response.setContentType("text/html");
	PrintWriter out = response.getWriter();
	try{
	String vname=request.getParameter("t1").trim();
	String complain=request.getParameter("t2").trim();
	String officer=request.getParameter("t3").trim();
	String address=request.getParameter("t4").trim();
	String contact=request.getParameter("t5").trim();
    String mail=request.getParameter("t6").trim();
	
    String input[]={vname,complain,officer,address,contact,mail};
	String register = DBCon.addVictim(input);
	if(register.equals("Completed")){
		response.sendRedirect("AdminScreen.jsp?t1=Victim complain details successfully added");
	}else{
			RequestDispatcher rd=request.getRequestDispatcher("RegisterVictims.jsp?t1= "+register);
			rd.forward(request, response);
		}
		
		}catch(Exception e){
		e.printStackTrace();
	}
	}

}
