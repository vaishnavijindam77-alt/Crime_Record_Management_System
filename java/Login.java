import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.Statement;
import java.sql.ResultSet;
import com.DBCon;

public class Login extends HttpServlet {
public void doPost(HttpServletRequest request, HttpServletResponse response)	throws ServletException, IOException {
	response.setContentType("text/html");
	boolean flag=false;
	PrintWriter out = response.getWriter();
	String user=request.getParameter("t1").trim();
	String pass=request.getParameter("t2").trim();
	try{
    if(user.equals("admin") && pass.equals("admin")){
		flag=true;
		HttpSession session=request.getSession();
		session.setAttribute("user",user);
		response.sendRedirect("AdminScreen.jsp");
	}
	else{
		 String input[]={user,pass};
		 String msg=DBCon.login(input);
		 if(msg.equals("valid login")){
			  flag=true;
			 HttpSession session=request.getSession();
			session.setAttribute("user",user);
			RequestDispatcher rd=request.getRequestDispatcher("OfficerScreen.jsp");
			rd.forward(request, response);
		 }
		
	}
	if(!flag)
		response.sendRedirect("Login.jsp?t1=Invalid Login details");
	}catch(Exception e){
		e.printStackTrace();
	}
	}

}
