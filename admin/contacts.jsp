<%@ page import="java.sql.*" %>

<%
/* -------- SESSION CHECK -------- */
if(session.getAttribute("admin") == null){
    response.sendRedirect("../login.jsp");
}

/* -------- DELETE LOGIC -------- */
if(request.getParameter("deleteId") != null){
    try {
        int deleteId = Integer.parseInt(request.getParameter("deleteId"));
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conDel = DriverManager.getConnection("jdbc:mysql://localhost:3306/cars24","root","");
        PreparedStatement psDel = conDel.prepareStatement("DELETE FROM contact_us WHERE id=?");
        psDel.setInt(1, deleteId);
        psDel.executeUpdate();
        psDel.close();
        conDel.close();
        response.sendRedirect("contacts.jsp");
    } catch(Exception e) { e.printStackTrace(); }
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin - Contact Us | Cars 24X7</title>
    <link rel="stylesheet" href="../bootstrap-5.3.3-dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        body { 
            background-color: #f4f7f6; 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; 
        }
        
        /* Sidebar Styling */
        .sidebar { 
            height: 100vh; 
            width: 250px; 
            position: fixed; 
            background: #1a1d2b; 
            color: white; 
            padding-top: 20px; 
        }
        .sidebar h2 { 
            color: white; 
            text-align: center; 
            margin-bottom: 30px; 
            font-weight: bold; 
        }
        .sidebar a { 
            padding: 15px 25px; 
            text-decoration: none; 
            font-size: 16px; 
            color: #a4a6b3; 
            display: block; 
            transition: 0.3s; 
        }
        .sidebar a:hover { 
            background: #2c2f3f; 
            color: white; 
        }
        .sidebar a i { 
            margin-right: 10px; 
        }
        .sidebar a.active { 
            background: #2c2f3f; 
            color: white; 
            border-left: 4px solid #4A90E2; 
        }

        /* Main Content Styling */
        .main-content { 
            margin-left: 250px; 
            padding: 40px; 
        }
        .header-section { 
            display: flex; 
            justify-content: space-between; 
            align-items: center; 
            margin-bottom: 30px; 
        }
        
        /* Card Style for Table */
        .data-card { 
            background: white;
            border-radius: 15px; 
            padding: 25px; 
            box-shadow: 0 4px 12px rgba(0,0,0,0.05); 
            border: none; 
        }
        .table thead { 
            background-color: #f8f9fa; 
            color: #333; 
        }
        .table th { 
            border: none; 
            padding: 15px; 
            font-weight: 600; 
        }
        .table td { 
            padding: 15px; 
            vertical-align: middle; 
            border-top: 1px solid #eee; 
        }
        
        .btn-delete { 
            background-color: #ff4d4d; 
            border: none; 
            border-radius: 8px; 
            padding: 5px 15px; 
        }
        .btn-delete:hover {
            background-color: #e60000; 
        }
    </style>
</head>
<body>

<div class="sidebar">
    <h2>Cars 24X7</h2>
    <a href="dashboard.jsp"><i class="fas fa-th-large"></i> Dashboard</a>
    <a href="contacts.jsp" class="active"><i class="fas fa-envelope"></i> Contact</a>
    <a href="feedback.jsp"><i class="fas fa-star"></i> Feedback</a>
    <a href="bookings.jsp"><i class="fas fa-car"></i> Bookings</a>
    <a href="offers.jsp"><i class="fas fa-tags"></i> Offers</a>
    <a href="admins.jsp"><i class="fas fa-user-shield"></i> Admins</a>
</div>

<div class="main-content">
    <div class="header-section">
        <h3 class="fw-bold">Contact Us Messages</h3>
        <a href="../logout.jsp" class="btn btn-danger px-4 shadow-sm" style="border-radius: 10px;">Logout</a>
    </div>

    <div class="data-card">
        <table class="table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Contact No</th>
                    <th>Message</th>
                    <th class="text-center">Action</th>
                </tr>
            </thead>
            <tbody>
                <%
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/cars24","root","");
                    Statement st = con.createStatement();
                    ResultSet rs = st.executeQuery("SELECT * FROM contact_us ORDER BY id DESC");

                    while(rs.next()){
                %>
                <tr>
                    <td>#<%= rs.getInt("id") %></td>
                    <td class="fw-semibold text-capitalize"><%= rs.getString("name") %></td>
                    <td><%= rs.getString("cno") %></td>
                    <td class="text-muted"><%= rs.getString("message") %></td>
                    <td class="text-center">
                        <a href="contacts.jsp?deleteId=<%= rs.getInt("id") %>" 
                           class="btn btn-danger btn-sm px-3"
                           onclick="return confirm('Are you sure you want to delete this?')">
                           <i class="fas fa-trash-alt"></i> Delete
                        </a>
                    </td>
                </tr>
                <%
                    }
                    rs.close(); st.close(); con.close();
                } catch(Exception e) { out.print(e); }
                %>
            </tbody>
        </table>
    </div>
</div>

</body>
</html>