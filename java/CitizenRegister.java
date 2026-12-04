import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.util.List;
import java.util.Iterator;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
//import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;
import com.DBCon;



public class CitizenRegister extends HttpServlet {
	private static final long serialVersionUID = 1L;
       byte b[]=null;
       String cname,age,contact,mail,address,apply;
   
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		DiskFileItemFactory factory = new DiskFileItemFactory();
	    factory.setSizeThreshold(1*1024*1024);
	    factory.setRepository(new File("\\C"));
        ServletFileUpload upload = new ServletFileUpload(factory);
	    upload.setSizeMax(1*1024*1024);
        try{ 
	       List fileItems = upload.parseRequest(request);
		   Iterator itr = fileItems.iterator();
		   while(itr.hasNext()) {
				FileItem item = (FileItem) itr.next();
				 if (item.isFormField())
		           {
		              String name = item.getFieldName();
		              String value = item.getString();
		              if(name.equals("t1")){
		            	  cname=value;
		              }
		              if(name.equals("t2")){
		            	  age=value;
		              }
		              if(name.equals("t3")){
		            	  contact=value;
		              }
		              if(name.equals("t4")){
		            	  mail=value;
		              }
					  if(name.equals("t5")){
		            	  address=value;
		              }
					  if(name.equals("t6")){
		            	  apply=value;
		              }
		           }else{
		        	   InputStream in=item.getInputStream();
		        	   b = new byte[in.available()];
		        	   in.read(b,0,b.length);
		           }
		   }
		   }catch(Exception e){
			   e.printStackTrace();
		   }
		   
		int i=DBCon.saveCitizen(cname,age,contact,mail,address,apply,b);
		if(i > 0){
			RequestDispatcher rd=request.getRequestDispatcher("Citizen.jsp?t1=Request accepted. You will receive sms or mail from us soon");
			rd.forward(request,response);
			}else{
				RequestDispatcher rd=request.getRequestDispatcher("Citizen.jsp?t1=Request cannot be accepted");
				rd.forward(request,response);	
			}
	}

}
