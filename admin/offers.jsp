<%@ page import="java.sql.*" %>
<%
/* -------- SESSION CHECK -------- */
if(session.getAttribute("admin") == null){
    response.sendRedirect("../login.jsp");
}

/* -------- DB CONNECTION -------- */
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/cars24","root","");

/* -------- ADD OFFER LOGIC -------- */
if(request.getParameter("add") != null){
    PreparedStatement ps = con.prepareStatement("INSERT INTO offers(offer_text,is_active) VALUES(?,1)");
    ps.setString(1, request.getParameter("offer_text"));
    ps.executeUpdate();
    response.sendRedirect("offers.jsp");
}

/* -------- TOGGLE STATUS LOGIC -------- */
if(request.getParameter("toggle") != null){
    PreparedStatement ps = con.prepareStatement("UPDATE offers SET is_active = NOT is_active WHERE id=?");
    ps.setInt(1, Integer.parseInt(request.getParameter("toggle")));
    ps.executeUpdate();
    response.sendRedirect("offers.jsp");
}

/* -------- DELETE LOGIC -------- */
if(request.getParameter("deleteId") != null){
    int deleteId = Integer.parseInt(request.getParameter("deleteId"));
    PreparedStatement psDel = con.prepareStatement("DELETE FROM offers WHERE id=?");
    psDel.setInt(1, deleteId);
    psDel.executeUpdate();
    response.sendRedirect("offers.jsp");
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin - Manage Offers | Cars 24X7</title>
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
            padding: 15px; 
            vertical-align: middle; 
            border-top: 1px solid #eee; 
        }

        /* 5. STATUS BADGES */
        .badge-active { 
            background: #e6fffa; 
            color: #047481; 
            padding: 5px 12px; 
            border-radius: 6px; 
            font-weight: 700; 
            font-size: 12px; 
        }
        .badge-hidden { 
            background: #fff5f5; 
            color: #c53030; 
            padding: 5px 12px; 
            border-radius: 6px; 
            font-weight: 700; 
            font-size: 12px; 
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
    <a href="offers.jsp" class="active"><i class="fas fa-tags"></i> Offers</a>
    <a href="admins.jsp"><i class="fas fa-user-shield"></i> Admins</a>
</div>

<div class="main-content">
    <div class="header-section">
        <h3 class="fw-bold text-dark">Promotional Offers</h3>
        <a href="../logout.jsp" class="btn btn-danger px-4 shadow-sm" style="border-radius: 10px;">Logout</a>
    </div>

    <div class="data-card">
        <h5 class="fw-bold mb-3"><i class="fas fa-plus-circle me-2"></i> Create New Offer</h5>
        <form method="post" class="row g-2">
            <div class="col-md-10">
                <input type="text" name="offer_text" class="form-control py-2" required>
            </div>
            <div class="col-md-2 d-grid">
                <button class="btn btn-primary fw-bold" name="add">Add Offer</button>
            </div>
        </form>
    </div>

    <div class="data-card">
        <div class="table-responsive">
            <table class="table">
                <thead>
                    <tr>
                        <th width="10%">ID</th>
                        <th width="50%">Offer Description</th>
                        <th width="15%" class="text-center">Status</th>
                        <th width="25%" class="text-center">Actions</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    Statement st = con.createStatement();
                    ResultSet rs = st.executeQuery("SELECT * FROM offers ORDER BY id DESC");
                    while(rs.next()){
                %>
                    <tr>
                        <td class="text-muted">#<%= rs.getInt("id") %></td>
                        <td class="fw-semibold"><%= rs.getString("offer_text") %></td>
                        <td class="text-center">
                            <% if(rs.getInt("is_active")==1){ %>
                                <span class="badge-active">ACTIVE</span>
                            <% } else { %>
                                <span class="badge-hidden">HIDDEN</span>
                            <% } %>
                        </td>
                        <td class="text-center">
                            <a href="offers.jsp?toggle=<%= rs.getInt("id") %>" class="btn btn-warning btn-sm px-3 me-1">
                                <i class="fas fa-sync-alt"></i> Toggle
                            </a>
                            <a href="offers.jsp?deleteId=<%= rs.getInt("id") %>" class="btn btn-danger btn-sm px-3" onclick="return confirm('Delete this Offer?')">
                                <i class="fas fa-trash-alt"></i> Delete
                            </a>
                        </td>
                    </tr>
                <% } %>
                </tbody>
            </table>
        </div>
    </div>
</div>

<% st.close(); con.close(); %>

</body>
</html>