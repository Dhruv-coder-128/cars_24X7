<%@ page import="java.sql.*" %>
<%
/* -------- SESSION CHECK -------- */
if(session.getAttribute("admin") == null){
    response.sendRedirect("../login.jsp");
}

/* -------- DB CONNECTION -------- */
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/cars24","root","");

/* -------- ADD ADMIN LOGIC -------- */
if(request.getParameter("add") != null){
    PreparedStatement ps = con.prepareStatement("INSERT INTO admin(username,password) VALUES(?,?)");
    ps.setString(1, request.getParameter("username"));
    ps.setString(2, request.getParameter("password"));
    ps.executeUpdate();
    response.sendRedirect("admins.jsp");
}

/* -------- DELETE LOGIC (Main Admin ID 1 Secure) -------- */
if(request.getParameter("delete") != null){
    int delId = Integer.parseInt(request.getParameter("delete"));
    if(delId != 1){ 
        PreparedStatement ps = con.prepareStatement("DELETE FROM admin WHERE id=?");
        ps.setInt(1, delId);
        ps.executeUpdate();
    }
    response.sendRedirect("admins.jsp");
}

/* -------- UPDATE LOGIC -------- */
if(request.getParameter("update") != null){
    PreparedStatement ps = con.prepareStatement("UPDATE admin SET username=?, password=? WHERE id=?");
    ps.setString(1, request.getParameter("username"));
    ps.setString(2, request.getParameter("password"));
    ps.setInt(3, Integer.parseInt(request.getParameter("id")));
    ps.executeUpdate();
    response.sendRedirect("admins.jsp");
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Management | Cars 24X7</title>
    <link rel="stylesheet" href="../bootstrap-5.3.3-dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        /* 1. BASE STYLES */
        body { 
            background-color: #f4f7f6; 
            font-family: 'Segoe UI', sans-serif; 
            margin: 0; 
        }
        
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
        
        /* 4. FORM & DATA CARD */
        .data-card { 
            background: white; 
            border-radius: 15px; 
            padding: 25px; 
            box-shadow: 0 4px 12px rgba(0,0,0,0.05); 
            border: none; 
            margin-bottom: 25px; 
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
            padding: 12px 15px; 
            vertical-align: middle; 
            border-top: 1px solid #eee; 
        }

        /* 5. INPUT STYLING */
        .form-control-custom { 
            border: 1px solid #e2e8f0; 
            border-radius: 8px; 
            padding: 8px 12px; 
            font-size: 14px; 
        }
        .form-control-custom:focus { 
            border-color: #4A90E2; 
            box-shadow: none; 
        }
        .badge-main { 
            background: #e2e8f0; 
            color: #475569; 
            padding: 5px 10px; 
            border-radius: 6px; 
            font-size: 11px; 
            font-weight: 700; 
        }
    </style>
</head>
<body>

<div class="sidebar">
    <h2>Cars 24X7</h2>
    <a href="dashboard.jsp"><i class="fas fa-th-large"></i> Dashboard</a>
    <a href="contacts.jsp"><i class="fas fa-envelope"></i> Contact</a>
    <a href="feedback.jsp"><i class="fas fa-star"></i> Feedback</a>
    <a href="bookings.jsp"><i class="fas fa-car"></i> Bookings</a>
    <a href="offers.jsp"><i class="fas fa-tags"></i> Offers</a>
    <a href="admins.jsp" class="active"><i class="fas fa-user-shield"></i> Admins</a>
</div>

<div class="main-content">
    <div class="header-section">
        <h3 class="fw-bold text-dark">System Administrators</h3>
        <a href="../logout.jsp" class="btn btn-danger px-4 shadow-sm" style="border-radius: 10px;">Logout</a>
    </div>

    <div class="data-card">
        <h5 class="fw-bold mb-3"><i class="fas fa-user-plus me-2"></i> Register New Admin</h5>
        <form method="post" class="row g-2">
            <div class="col-md-5">
                <input type="text" name="username" class="form-control py-2" placeholder="Username" required>
            </div>
            <div class="col-md-5">
                <input type="password" name="password" class="form-control py-2" placeholder="Password" required>
            </div>
            <div class="col-md-2 d-grid">
                <button class="btn btn-primary fw-bold" name="add">Add Admin</button>
            </div>
        </form>
    </div>

    <div class="data-card">
        <div class="table-responsive">
            <table class="table">
                <thead>
                    <tr>
                        <th width="10%">ID</th>
                        <th width="35%">Username</th>
                        <th width="35%">Password</th>
                        <th width="20%" class="text-center">Actions</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    Statement st = con.createStatement();
                    ResultSet rs = st.executeQuery("SELECT * FROM admin");
                    while(rs.next()){ 
                        int adminId = rs.getInt("id");
                %>
                    <tr>
                        <form method="post">
                            <td class="text-muted">
                                #<%= adminId %>
                                <input type="hidden" name="id" value="<%= adminId %>">
                            </td>
                            <td>
                                <input type="text" name="username" class="form-control form-control-sm form-control-custom" value="<%= rs.getString("username") %>">
                            </td>
                            <td>
                                <input type="text" name="password" class="form-control form-control-sm form-control-custom" value="<%= rs.getString("password") %>">
                            </td>
                            <td class="text-center">
                                <div class="d-flex justify-content-center gap-2">
                                    <button name="update" class="btn btn-warning btn-sm px-3" title="Update Admin">
                                        <i class="fas fa-save"></i>
                                    </button>
                                    
                                    <% if(adminId != 1){ %>
                                        <a href="admins.jsp?delete=<%= adminId %>" class="btn btn-danger btn-sm px-3" onclick="return confirm('Remove this admin?')">
                                            <i class="fas fa-user-minus"></i>
                                        </a>
                                    <% } else { %>
                                        <span class="badge-main text-uppercase">Root Admin</span>
                                    <% } %>
                                </div>
                            </td>
                        </form>
                    </tr>
                <% } rs.close(); st.close(); con.close(); %>
                </tbody>
            </table>
        </div>
    </div>
</div>

</body>
</html>