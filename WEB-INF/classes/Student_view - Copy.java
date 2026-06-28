import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class Student_view extends HttpServlet {
	@Override
	public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
		response.setContentType("text/html");
		response.setCharacterEncoding("UTF-8");
		PrintWriter out = response.getWriter();

		out.println("<h2>Student View</h2>");
		RequestDispatcher rd = request.getRequestDispatcher("menu.jsp");
		rd.include(request, response);
		try {
			Connection cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/sy25","root","");
			Statement st = cn.createStatement();
			ResultSet rs = st.executeQuery("select * from student");

			out.println("<table border=1>");
			out.println("<tr><td>ID</td><td>RollNo</td><td>Name</td><td>Age</td><td>City</td><td>Operation</td></tr>");
			while (rs.next()) {
				out.println("<tr>");
				out.println("<td>" + rs.getInt(1) + "</td>");
				out.println("<td>" + rs.getInt(2) + "</td>");
				out.println("<td>" + rs.getString(3) + "</td>");
				out.println("<td>" + rs.getInt(4) + "</td>");
				out.println("<td>" + rs.getString(5) + "</td>");
				out.println("<td><a href='/bca24/Student_update.jsp?id=" + rs.getInt(1)
						+ "'> Update </a> &nbsp; <a href='/bca24/Student_delete?id=" + rs.getInt(1)
						+ "'> Delete </a></td>");
				out.println("</tr>");
			}
			out.println("</table>");

		} catch (Exception e) {
			out.println(e);
		}
	}
}