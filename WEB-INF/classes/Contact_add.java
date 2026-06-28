import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import java.sql.*;

public class Contact_add extends HttpServlet 
{
    	@Override
    	public void doGet(HttpServletRequest request,HttpServletResponse response) throws IOException, ServletException
    	{
        	response.setContentType("text/html");
        	response.setCharacterEncoding("UTF-8");
        	PrintWriter out = response.getWriter();

		String name = request.getParameter("name");
		String cno = request.getParameter("cno");
		String message = request.getParameter("message");

		try{
			Connection cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/cars24","root","");
			PreparedStatement st  = cn.prepareStatement("insert into contact_us values(null,?,?,?)"); 
			st.setString(1,name);
			st.setString(2,cno);
			st.setString(3,message);
			int no = st.executeUpdate();			
			if(no > 0)
			{
				//out.println("Record Inserted...");
				response.sendRedirect("index.jsp");
			}
			else
			{
				out.println("Record Not Inserted...");
			}
			st.close();
			cn.close();
			
		}
		catch(Exception e)
		{
			out.println(e);
		}
    	}
}