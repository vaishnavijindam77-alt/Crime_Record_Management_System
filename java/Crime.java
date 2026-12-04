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

public class Crime extends HttpServlet {
public void doPost(HttpServletRequest request, HttpServletResponse response)	throws ServletException, IOException {
	response.setContentType("text/html");
	PrintWriter out = response.getWriter();
	try{
	String area=request.getParameter("t1").trim();
	String witness=request.getParameter("t2").trim();
	String details=request.getParameter("t3").trim();
	
	
    String input[]={area,witness,details};
	String register = DBCon.addCrime(input);
	if(register.equals("Completed")){
		response.sendRedirect("WriterOfficer.jsp?t1=Given crime details successfully added");
	}else{
			RequestDispatcher rd=request.getRequestDispatcher("CrimeDetails.jsp?t1= "+register);
			rd.forward(request, response);
		}
		
		}catch(Exception e){
		e.printStackTrace();
	}
	}

}
