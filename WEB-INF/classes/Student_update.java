import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class Student_update extends HttpServlet 
{
    	@Override
    	public void doGet(HttpServletRequest request,HttpServletResponse response) throws IOException, ServletException
    	{
        	response.setContentType("text/html");
        	response.setCharacterEncoding("UTF-8");
        	PrintWriter out = response.getWriter();
			
		int id = Integer.parseInt(request.getParameter("id"));
		int rno = Integer.parseInt(request.getParameter("rno"));
		String  nm = request.getParameter("nm");
		int age = Integer.parseInt(request.getParameter("age"));
		String city = request.getParameter("city");

		
		try{
			Connection cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/sy25","root","");
			PreparedStatement st  = cn.prepareStatement("UPDATE student SET rollno = ?, name=?,age=?,city=? WHERE id = ?"); 
			st.setInt(1,rno);
			st.setString(2,nm);
			st.setInt(3,age);
			st.setString(4,city);
			st.setInt(5,id);
			st.executeUpdate();

			out.println("<script>alert('Record Update...')</script>");
			response.sendRedirect("Student_view");			
		}catch(Exception e){
			out.println("Connection Not Successfull");
		}
    	}
}