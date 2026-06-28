<%@ page import="java.sql.*" %>

<%
/* -------- SESSION CHECK -------- */
if(session.getAttribute("admin") == null){
    response.sendRedirect("../login.jsp");
}

/* -------- DELETE / CANCEL LOGIC -------- */
if(request.getParameter("deleteId") != null){
    try {
        int deleteId = Integer.parseInt(request.getParameter("deleteId"));
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conDel = DriverManager.getConnection("jdbc:mysql://localhost:3306/cars24","root","");
        PreparedStatement psDel = conDel.prepareStatement("DELETE FROM booking WHERE id=?");
        psDel.setInt(1, deleteId);
        psDel.executeUpdate();
        psDel.close();
        conDel.close();
        response.sendRedirect("bookings.jsp");
    } catch(Exception e) { e.printStackTrace(); }
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin - Bookings | Cars 24X7</title>
    <link rel="stylesheet" href="../bootstrap-5.3.3-dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        /* 1. BASE STYLES */
        body { background-color: #f4f7f6; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; margin: 0; }
        
        /* 2. SIDEBAR MODULAR DESIGN */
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

        /* 3. MAIN CONTENT AREA */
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
        
        /* 4. TABLE DATA CARD */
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
        
        /* 5. PRICE & BADGE STYLING */
        .price-text { 
            font-weight: 700; 
            color: #2e7d32; 
        }
        .car-badge { 
            background: #e3f2fd; 
            color: #1976d2; 
            padding: 5px 12px; 
            border-radius: 6px; 
            font-weight: 600; 
            border: 1px solid #bbdefb; 
        }
    </style>
</head>
<body>

<div class="sidebar">
    <h2>Cars 24X7</h2>
    <a href="dashboard.jsp"><i class="fas fa-th-large"></i> Dashboard</a>
    <a href="contacts.jsp"><i class="fas fa-envelope"></i> Contact</a>
    <a href="feedback.jsp"><i class="fas fa-star"></i> Feedback</a>
    <a href="bookings.jsp" class="active"><i class="fas fa-car"></i> Bookings</a>
    <a href="offers.jsp"><i class="fas fa-tags"></i> Offers</a>
    <a href="admins.jsp"><i class="fas fa-user-shield"></i> Admins</a>
</div>

<div class="main-content">
    <div class="header-section">
        <h3 class="fw-bold text-dark">Active Car Bookings</h3>
        <a href="../logout.jsp" class="btn btn-danger px-4 shadow-sm" style="border-radius: 10px;">Logout</a>
    </div>

    <div class="data-card">
        <div class="table-responsive">
            <table class="table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Customer</th>
                        <th>Car Details</th>
                        <th>Duration</th>
                        <th>Total Rent</th>
                        <th>Start Date</th>
                        <th class="text-center">Action</th>
                    </tr>
                </thead>
                <tbody>
                <%
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/cars24","root","");
                    Statement st = con.createStatement();
                    ResultSet rs = st.executeQuery("SELECT * FROM booking ORDER BY id DESC");

                    while(rs.next()){
                %>
                    <tr>
                        <td class="text-muted">#<%= rs.getInt("id") %></td>
                        <td>
                            <div class="fw-bold"><%= rs.getString("nm") %></div>
                            <small class="text-muted"><%= rs.getString("cno") %></small>
                        </td>
                        <td><span class="car-badge"><%= rs.getString("car_name") %></span></td>
                        <td><%= rs.getInt("days") %> Days</td>
                        <td>
                            <div class="price-text">&#8377;<%= rs.getInt("final-price") %></div>
                            <small class="text-muted">@ &#8377;<%= rs.getInt("price_day") %>/day</small>
                        </td>
                        <td><%= rs.getString("start_date") %></td>
                        <td class="text-center">
                            <a href="bookings.jsp?deleteId=<%= rs.getInt("id") %>" 
                               class="btn btn-danger btn-sm px-3"
                               onclick="return confirm('Are you sure you want to cancel this booking?')">
                               <i class="fas fa-times-circle"></i> Cancel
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