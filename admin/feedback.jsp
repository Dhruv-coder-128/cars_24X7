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
        PreparedStatement psDel = conDel.prepareStatement("DELETE FROM feedback WHERE id=?");
        psDel.setInt(1, deleteId);
        psDel.executeUpdate();
        psDel.close();
        conDel.close();
        response.sendRedirect("feedback.jsp");
    } catch(Exception e) { e.printStackTrace(); }
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin - Feedback | Cars 24X7</title>
    <link rel="stylesheet" href="../bootstrap-5.3.3-dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        body { 
            background-color: #f4f7f6; 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; 
            margin: 0; 
        }
        
        /* Sidebar Styling (Exact Same as Contacts) */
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
            width: 20px; 
            text-align: center; 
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
            font-size: 14px; 
        }
        .table td { 
            padding: 15px; 
            vertical-align: middle; 
            border-top: 1px solid #eee; 
            font-size: 14px; 
        }
        
        /* Rating Badge */
        .rating-badge { 
            background: #fff9db; 
            color: #fab005; 
            padding: 4px 10px; 
            border-radius: 8px; 
            font-weight: bold; 
            border: 1px solid #ffe066; 
        }
    </style>
</head>
<body>

<div class="sidebar">
    <h2>Cars 24X7</h2>
    <a href="dashboard.jsp"><i class="fas fa-th-large"></i> Dashboard</a>
    <a href="contacts.jsp"><i class="fas fa-envelope"></i> Contact</a>
    <a href="feedback.jsp" class="active"><i class="fas fa-star"></i> Feedback</a>
    <a href="bookings.jsp"><i class="fas fa-car"></i> Bookings</a>
    <a href="offers.jsp"><i class="fas fa-tags"></i> Offers</a>
    <a href="admins.jsp"><i class="fas fa-user-shield"></i> Admins</a>
</div>

<div class="main-content">
    <div class="header-section">
        <h3 class="fw-bold text-dark">Customer Feedback</h3>
        <a href="../logout.jsp" class="btn btn-danger px-4 shadow-sm" style="border-radius: 10px;">Logout</a>
    </div>

    <div class="data-card">
        <div class="table-responsive">
            <table class="table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>User Details</th>
                        <th>Contact</th>
                        <th>Car Model</th>
                        <th>Rating</th>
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
                    ResultSet rs = st.executeQuery("SELECT * FROM feedback ORDER BY id DESC");

                    while(rs.next()){
                %>
                    <tr>
                        <td class="text-muted">#<%= rs.getInt("id") %></td>
                        <td>
                            <div class="fw-bold text-capitalize"><%= rs.getString("name") %></div>
                            <small class="text-muted"><%= rs.getString("email") %></small>
                        </td>
                        <td><%= rs.getString("cno") %></td>
                        <td>
                            <span class="badge bg-light text-dark border">
                                <%= rs.getString("brand") %> <%= rs.getString("model") %>
                            </span>
                        </td>
                        <td>
                            <span class="rating-badge">
                                <i class="fas fa-star"></i> <%= rs.getString("rating") %>
                            </span>
                        </td>
                        <td class="text-muted" style="max-width: 200px;"><%= rs.getString("message") %></td>
                        <td class="text-center">
                            <a href="feedback.jsp?deleteId=<%= rs.getInt("id") %>" 
                               class="btn btn-danger btn-sm px-3"
                               onclick="return confirm('Delete this feedback?')">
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
</div>

</body>
</html>