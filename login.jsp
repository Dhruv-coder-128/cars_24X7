<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
  <title>Cars 24x7</title>

  <!-- Bootstrap -->
  <link rel="stylesheet" href="bootstrap-5.3.3-dist/css/bootstrap.min.css">

  <!-- Main Site CSS -->
  <link rel="stylesheet" href="style.css">

  <!-- Admin Login CSS -->
  <!-- <link rel="stylesheet" href="admin-login.css"> -->
</head>

<body>

<% request.setAttribute("hideThemeToggle", true); %>

<%@ include file="header.jsp" %>

<%
String error = "";

if(request.getMethod().equalsIgnoreCase("POST")){

  String username = request.getParameter("username");
  String password = request.getParameter("password");

  try{
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(
      "jdbc:mysql://localhost:3306/cars24","root",""
    );

    PreparedStatement ps = con.prepareStatement(
      "SELECT * FROM admin WHERE username=? AND password=?"
    );
    ps.setString(1, username);
    ps.setString(2, password);

    ResultSet rs = ps.executeQuery();

    if(rs.next()){
      session.setAttribute("admin", username);
      response.sendRedirect("admin/dashboard.jsp");
    } else {
      error = "Invalid Username or Password";
    }

    con.close();
  } catch(Exception e){
    out.println(e);
  }
}
%>

<!-- LOGIN PAGE -->
<div class="admin-login-wrapper">
  <div class="admin-login-card">

    <h3 class="admin-login-title">ADMIN LOGIN</h3>

    <form method="post">
      <input type="text" name="username"
             class="admin-input"
             placeholder="Username" required>

      <input type="password" name="password"
             class="admin-input"
             placeholder="Password" required>

      <button class="admin-login-btn" type="submit">
        Login
      </button>
    </form>

    <% if(!error.equals("")) { %>
      <p class="login-error"><%= error %></p>
    <% } %>

  </div>
</div>

<!-- <%@ include file="footer.jsp" %> -->

</body>
</html>
