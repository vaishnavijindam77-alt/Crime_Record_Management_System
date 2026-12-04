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

public class NewChargesheet extends HttpServlet {
public void doPost(HttpServletRequest request, HttpServletResponse response)	throws ServletException, IOException {
	response.setContentType("text/html");
	PrintWriter out = response.getWriter();
	try{
	String cname=request.getParameter("t1").trim();
	String crime=request.getParameter("t2").trim();
	String previous=request.getParameter("t3").trim();
	String address=request.getParameter("t4").trim();
	String age=request.getParameter("t5").trim();
    String contact=request.getParameter("t6").trim();
	String officer=request.getParameter("t7").trim();
	
    String input[]={cname,crime,previous,address,age,contact,officer};
	String register = DBCon.addChargesheet(input);
	if(register.equals("Completed")){
		response.sendRedirect("WriterOfficer.jsp?t1=Chargesheet registered successfully");
	}else{
			RequestDispatcher rd=request.getRequestDispatcher("NewChargesheet.jsp?t1= "+register);
			rd.forward(request, response);
		}
		
		}catch(Exception e){
		e.printStackTrace();
	}
	}

}
