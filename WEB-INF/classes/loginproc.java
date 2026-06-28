import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class loginproc extends HttpServlet {
	@Override
    public void doGet(HttpServletRequest request,HttpServletResponse response) throws IOException, ServletException
	{
    	response.setContentType("text/html");
    	PrintWriter out = response.getWriter();

		String nm = request.getParameter("nm");
		String password = request.getParameter("pass");
		out.println(nm);
		out.println(password);

		if(nm.equals("dhruv") && password.equals("1234")) {
			HttpSession session = request.getSession();
			session.setAttribute("admin", nm);
			response.sendRedirect("Contact_view");
			out.println("Login Success...");
		} else {
			out.println("Invalid credentials");
			out.println("<a href='index.html'>Go back</a>");
		}
    }
}