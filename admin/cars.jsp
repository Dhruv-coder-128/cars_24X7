<!-- <%@ page import="java.sql.*" %>
<%
if(session.getAttribute("admin") == null){
    response.sendRedirect("../login.jsp");
}

/* -------- DELETE CAR -------- */
if(request.getParameter("deleteId") != null){
    int id = Integer.parseInt(request.getParameter("deleteId"));

    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/cars24","root",""
    );

    PreparedStatement ps = con.prepareStatement(
        "DELETE FROM cars WHERE id=?"
    );
    ps.setInt(1, id);
    ps.executeUpdate();

    con.close();
    response.sendRedirect("cars.jsp");
}

/* -------- ADD CAR -------- */
if(request.getMethod().equalsIgnoreCase("POST")){
    String name = request.getParameter("car_name");
    int price = Integer.parseInt(request.getParameter("price_day"));
    String model = request.getParameter("model");
    String power = request.getParameter("power");
    String gear = request.getParameter("gear");
    String image = request.getParameter("image");

    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/cars24","root",""
    );

    PreparedStatement ps = con.prepareStatement(
        "INSERT INTO cars(car_name,price_day,model,power,gear,image) VALUES (?,?,?,?,?,?)"
    );
    ps.setString(1, name);
    ps.setInt(2, price);
    ps.setString(3, model);
    ps.setString(4, power);
    ps.setString(5, gear);
    ps.setString(6, image);

    ps.executeUpdate();
    con.close();

    response.sendRedirect("cars.jsp");
}
%> -->




<!-- 
<!DOCTYPE html>
<html>
<head>
  <title>Admin - Cars</title>
  <link rel="stylesheet" href="../bootstrap-5.3.3-dist/css/bootstrap.min.css">
</head>
<body>

<h2 class="text-center mt-3">Manage Cars</h2>

<div class="container mt-4">

<form method="post" class="row g-2 mb-4">
  <div class="col-md-3">
    <input type="text" name="car_name" class="form-control" placeholder="Car Name" required>
  </div>
  <div class="col-md-2">
    <input type="number" name="price_day" class="form-control" placeholder="Price / Day" required>
  </div>
  <div class="col-md-2">
    <input type="text" name="model" class="form-control" placeholder="Model Year" required>
  </div>
  <div class="col-md-2">
    <input type="text" name="power" class="form-control" placeholder="Power" required>
  </div>
  <div class="col-md-2">
    <input type="text" name="gear" class="form-control" placeholder="Gear" required>
  </div>
  <div class="col-md-3 mt-2">
    <input type="text" name="image" class="form-control" placeholder="Image path" required>
  </div>
  <div class="col-md-12 mt-2">
    <button class="btn btn-success w-100">Add Car</button>
  </div>
</form>

<table class="table table-bordered table-striped">
<thead class="table-dark">
<tr>
  <th>ID</th>
  <th>Car</th>
  <th>Price/Day</th>
  <th>Model</th>
  <th>Power</th>
  <th>Gear</th>
  <th>Action</th>
</tr>
</thead>

<tbody>
<%
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/cars24","root",""
);
Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM cars");

while(rs.next()){
%>
<tr>
  <td><%= rs.getInt("id") %></td>
  <td><%= rs.getString("car_name") %></td>
  <td>&#8377;<%= rs.getInt("price_day") %></td>
  <td><%= rs.getString("model") %></td>
  <td><%= rs.getString("power") %></td>
  <td><%= rs.getString("gear") %></td>
  <td>
    <a href="cars.jsp?deleteId=<%= rs.getInt("id") %>"
       class="btn btn-danger btn-sm"
       onclick="return confirm('Delete this car?')">
       Delete
    </a>
  </td>
</tr>
<%
}
con.close();
%>
</tbody>
</table>

<a href="dashboard.jsp" class="btn btn-secondary">Back to Dashboard</a>

</div>
</body>
</html> -->
