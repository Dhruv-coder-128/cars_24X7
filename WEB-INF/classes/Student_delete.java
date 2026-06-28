import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class Student_delete extends HttpServlet 
{
    	@Override
    	public void doGet(HttpServletRequest request,HttpServletResponse response) throws IOException, ServletException
    	{
        	response.setContentType("text/html");
        	response.setCharacterEncoding("UTF-8");
        	PrintWriter out = response.getWriter();
			
		int id = Integer.parseInt(request.getParameter("id"));		
		try{
			Connection cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/sy25","root","");
			PreparedStatement st  = cn.prepareStatement("DELETE FROM student WHERE id = ?"); 
			st.setInt(1,id);
			st.executeUpdate();
			out.println("<script>alert('Record Deleted...')</script>");
			response.sendRedirect("Student_view");			
		}catch(Exception e){
			out.println("Connection Not Successfull");
		}
    	}
}