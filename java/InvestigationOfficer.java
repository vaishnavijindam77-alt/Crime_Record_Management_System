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

public class InvestigationOfficer extends HttpServlet {
public void doPost(HttpServletRequest request, HttpServletResponse response)	throws ServletException, IOException {
	response.setContentType("text/html");
	PrintWriter out = response.getWriter();
	try{
	String vname=request.getParameter("t1").trim();
	String cno=request.getParameter("t2").trim();
	String cdate=request.getParameter("t3").trim();
	String complain=request.getParameter("t4").trim();
	String officer=request.getParameter("t5").trim();
    String criminal=request.getParameter("t6").trim();
	String cno1=request.getParameter("t7").trim();
	String sheetdate=request.getParameter("t8").trim();
	String crime=request.getParameter("t9").trim();
	String report=request.getParameter("t10").trim();
	
    String input[]={vname,cno,cdate.trim(),complain,officer,criminal,cno1,sheetdate.trim(),crime,report};
	String register = DBCon.addInvestigation(input);
	if(register.equals("Completed")){
		response.sendRedirect("OfficerScreen.jsp?t1=Investigation report added");
	}else{
			RequestDispatcher rd=request.getRequestDispatcher("InvestigationOfficer.jsp?t1= "+register);
			rd.forward(request, response);
		}
		
		}catch(Exception e){
		e.printStackTrace();
	}
	}

}
