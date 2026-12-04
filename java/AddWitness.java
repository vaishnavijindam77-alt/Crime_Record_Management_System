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

public class AddWitness extends HttpServlet {
public void doPost(HttpServletRequest request, HttpServletResponse response)	throws ServletException, IOException {
	response.setContentType("text/html");
	PrintWriter out = response.getWriter();
	try{
	String vname=request.getParameter("t1").trim();
	String contact=request.getParameter("t2").trim();
	String complainno=request.getParameter("t3").trim();
	String complain=request.getParameter("t4").trim();
	String date=request.getParameter("t5").trim();
    String officer=request.getParameter("t6").trim();
	String witness=request.getParameter("t7").trim();
	
    String input[]={vname,contact,complainno,complain,date.trim(),officer,witness};
	String register = DBCon.addWitness(input);
	if(register.equals("Completed")){
		response.sendRedirect("WriterOfficer.jsp?t1=Witness details added successfully");
	}else{
			RequestDispatcher rd=request.getRequestDispatcher("Witness.jsp?t1= "+register);
			rd.forward(request, response);
		}
		
		}catch(Exception e){
		e.printStackTrace();
	}
	}

}
