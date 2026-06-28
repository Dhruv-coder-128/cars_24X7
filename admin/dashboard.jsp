<%@ page session="true" %>
<%@ page import="java.sql.*" %>
<%
/* -------- SESSION CHECK -------- */
if(session.getAttribute("admin") == null){
    response.sendRedirect("../login.jsp");
}

/* -------- DATA FETCHING -------- */
int bookings = 0, feedback = 0, offers = 0, admins = 0, contacts = 0;
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/cars24", "root", "");
    Statement st = con.createStatement();

    ResultSet rs1 = st.executeQuery("SELECT COUNT(*) FROM booking");
    if(rs1.next()) bookings = rs1.getInt(1);

    ResultSet rs2 = st.executeQuery("SELECT COUNT(*) FROM feedback");
    if(rs2.next()) feedback = rs2.getInt(1);

    ResultSet rs3 = st.executeQuery("SELECT COUNT(*) FROM offers");
    if(rs3.next()) offers = rs3.getInt(1);

    ResultSet rs4 = st.executeQuery("SELECT COUNT(*) FROM admin");
    if(rs4.next()) admins = rs4.getInt(1);
    
    ResultSet rs5 = st.executeQuery("SELECT COUNT(*) FROM contact_us");
    if(rs5.next()) contacts = rs5.getInt(1);
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard | Cars 24X7</title>
    <link rel="stylesheet" href="../bootstrap-5.3.3-dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <style>
        /* 1. GLOBAL RESET & BASE STYLES */
        body { 
            background-color: #f4f7f6; 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; 
            margin: 0; 
            overflow-x: hidden;
        }

        /* 2. SIDEBAR MODULAR DESIGN */
        .sidebar { 
            height: 100vh; 
            width: 250px; 
            position: fixed; 
            background: #1a1d2b; 
            color: white; 
            padding-top: 20px; 
            z-index: 1000;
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
            font-size: 15px; 
            color: #a4a6b3; 
            display: flex; 
            align-items: center; 
            transition: all 0.3s ease; 
        }
        .sidebar a i { 
            margin-right: 15px; 
            width: 20px; 
            text-align: center; 
        }
        .sidebar a:hover, .sidebar a.active { 
            background: #2c2f3f; 
            color: white; 
            border-left: 4px solid #3b82f6; 
        }

        /* 3. MAIN CONTENT AREA */
        .main-content { 
            margin-left: 250px; 
            padding: 30px; 
            min-height: 100vh;
        }

        /* 4. HEADER SECTION */
        .header-section { 
            display: flex; 
            justify-content: space-between; 
            align-items: center; 
            margin-bottom: 20px; 
            background: white;
            padding: 15px 25px;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.03);
        }
        .header-section h3 { 
            font-weight: 700; 
            color: #1a1d2b; 
            margin: 0; 
        }

        /* 5. STATS GRID CARDS */
        .stat-card { 
            background: white; 
            border-radius: 12px; 
            padding: 20px; 
            text-align: center; 
            box-shadow: 0 4px 12px rgba(0,0,0,0.05); 
            border: none; 
            transition: transform 0.3s ease;
        }
        .stat-card:hover { transform: translateY(-5px); }
        .stat-card h4 { 
            font-size: 26px; 
            font-weight: 700; 
            margin: 0; 
            color: #3b82f6; 
        }
        .stat-card p { 
            color: #6b7280; 
            margin: 5px 0 0 0; 
            font-weight: 500; 
            font-size: 14px;
        }

        /* 6. TABULAR DATA CARD */
        .data-card { 
            background: white; 
            border-radius: 15px; 
            padding: 25px; 
            box-shadow: 0 5px 20px rgba(0,0,0,0.05); 
            margin-top: 20px; 
        }
        .table { margin-bottom: 0; }
        .table thead th { 
            background-color: #f9fafb; 
            border: none; 
            padding: 15px; 
            color: #4b5563; 
            font-weight: 600;
        }
        .table tbody td { 
            padding: 15px; 
            vertical-align: middle; 
            border-top: 1px solid #f3f4f6; 
            color: #374151;
        }

        /* 7. CUSTOM COMPONENTS (Badges & Buttons) */
        .badge-status { 
            padding: 6px 12px; 
            border-radius: 20px; 
            font-size: 11px; 
            text-transform: uppercase; 
            letter-spacing: 0.5px;
            font-weight: 700;
            background: #dcfce7; 
            color: #166534; 
        }
        .btn-view { 
            background: #eff6ff; 
            color: #2563eb; 
            border: none; 
            padding: 6px 15px; 
            border-radius: 8px; 
            font-size: 13px; 
            font-weight: 600;
            text-decoration: none;
        }
        .btn-view:hover { background: #dbeafe; }
    </style>
</head>
<body>

<div class="sidebar">
    <h2>Cars 24X7</h2>
    <a href="dashboard.jsp" class="active"><i class="fas fa-th-large"></i> Dashboard</a>
    <a href="contacts.jsp"><i class="fas fa-envelope"></i> Contact</a>
    <a href="feedback.jsp"><i class="fas fa-star"></i> Feedback</a>
    <a href="bookings.jsp"><i class="fas fa-car"></i> Bookings</a>
    <a href="offers.jsp"><i class="fas fa-fire"></i> Offers</a>
    <a href="admins.jsp"><i class="fas fa-user-shield"></i> Admins</a>
</div>

<div class="main-content">
    <div class="header-section">
        <h3>Admin Panel</h3>
        <a href="../logout.jsp" class="btn btn-danger btn-sm px-4 py-2" style="border-radius: 8px;">Logout</a>
    </div>

    <div class="row g-3">
        <div class="col-md-2" style="flex: 0 0 20%; max-width: 20%;">
            <div class="stat-card">
                <h4><%= bookings %></h4>
                <p>Bookings</p>
            </div>
        </div>
        <div class="col-md-2" style="flex: 0 0 20%; max-width: 20%;">
            <div class="stat-card">
                <h4><%= contacts %></h4>
                <p>Contacts</p>
            </div>
        </div>
        <div class="col-md-2" style="flex: 0 0 20%; max-width: 20%;">
            <div class="stat-card">
                <h4><%= feedback %></h4>
                <p>Feedback</p>
            </div>
        </div>
        <div class="col-md-2" style="flex: 0 0 20%; max-width: 20%;">
            <div class="stat-card">
                <h4><%= offers %></h4>
                <p>Offers</p>
            </div>
        </div>
        <div class="col-md-2" style="flex: 0 0 20%; max-width: 20%;">
            <div class="stat-card">
                <h4><%= admins %></h4>
                <p>Admins</p>
            </div>
        </div>
    </div>

    <div class="row g-4 mt-3">
    
    <div class="col-md-8">
        <h5 class="fw-bold mb-3 text-secondary">Fleet Categories</h5>
        <div class="row g-3">
            <div class="col-md-4">
                <div class="data-card text-center border-0 shadow-sm py-4" style="background: #e0f2fe; border-bottom: 5px solid #0369a1 !important;">
                    <i class="fas fa-car-side fa-3x mb-3" style="color: #0369a1;"></i>
                    <h6 class="fw-bold m-0">Economy</h6>
                    <small class="text-muted">6 Cars Available</small>
                </div>
            </div>
            <div class="col-md-4">
                <div class="data-card text-center border-0 shadow-sm py-4" style="background: #fef3c7; border-bottom: 5px solid #d97706 !important;">
                    <i class="fas fa-shuttle-van fa-3x mb-3" style="color: #d97706;"></i>
                    <h6 class="fw-bold m-0">Luxury SUV</h6>
                    <small class="text-muted">4 Cars Rented</small>
                </div>
            </div>
            <div class="col-md-4">
                <div class="data-card text-center border-0 shadow-sm py-4" style="background: #dcfce7; border-bottom: 5px solid #15803d !important;">
                    <i class="fas fa-charging-station fa-3x mb-3" style="color: #15803d;"></i>
                    <h6 class="fw-bold m-0">Electric</h6>
                    <small class="text-muted">2 New Models</small>
                </div>
            </div>
        </div>

        
    </div>

<div class="col-md-4">
    <h5 class="fw-bold mb-1 text-secondary"><i class="fas fa-bolt text-warning"></i>Live Activity</h5>
    <div class="data-card p-3 shadow-sm border-0" style="min-height: 360px;">
        
        <%
        try {
            // 1. Fetch Last 2 Inquiries
            ResultSet rsInq = st.executeQuery("SELECT name, message FROM contact_us ORDER BY id DESC LIMIT 1");
            while(rsInq.next()) {
        %>
            <div class="d-flex align-items-center p-3 mb-2 rounded-3" style="background: #f0f9ff; border-left: 4px solid #3b82f6;">
                <div class="bg-white rounded-circle p-2 me-3 shadow-sm text-primary" style="width: 40px; height: 40px; display: flex; align-items: center; justify-content: center;">
                    <i class="fas fa-user-clock"></i>
                </div>
                <div>
                    <div class="fw-bold small">New Inquiry: <%= rsInq.getString("name") %></div>
                    <small class="text-muted text-truncate d-inline-block" style="max-width: 180px;"><%= rsInq.getString("message") %></small>
                </div>
            </div>
        <% 
            }

            // 2. Fetch Last 1 Booking
            ResultSet rsBook = st.executeQuery("SELECT nm, car_name FROM booking ORDER BY id DESC LIMIT 1");
            if(rsBook.next()) {
        %>
            <div class="d-flex align-items-center p-3 mb-2 rounded-3" style="background: #ecfdf5; border-left: 4px solid #10b981;">
                <div class="bg-white rounded-circle p-2 me-3 shadow-sm text-success" style="width: 40px; height: 40px; display: flex; align-items: center; justify-content: center;">
                    <i class="fas fa-key"></i>
                </div>
                <div>
                    <div class="fw-bold small">Car Rented: <%= rsBook.getString("nm") %></div>
                    <small class="text-muted"><%= rsBook.getString("car_name") %></small>
                </div>
            </div>
        <% 
            }

            // 3. Fetch Last 1 Feedback
            ResultSet rsFeed = st.executeQuery("SELECT name, rating FROM feedback ORDER BY id DESC LIMIT 1");
            if(rsFeed.next()) {
        %>
            <div class="d-flex align-items-center p-3 rounded-3" style="background: #fffbeb; border-left: 4px solid #f59e0b;">
                <div class="bg-white rounded-circle p-2 me-3 shadow-sm text-warning" style="width: 40px; height: 40px; display: flex; align-items: center; justify-content: center;">
                    <i class="fas fa-star"></i>
                </div>
                <div>
                    <div class="fw-bold small">New Feedback: <%= rsFeed.getString("name") %></div>
                    <small class="text-muted">Rating: <%= rsFeed.getString("rating") %> Stars</small>
                </div>
            </div>
        <% 
            }
        } catch(Exception e) { out.print(e); }
        %>

        <hr class="my-4">
        <div class="text-center">
            <a href="contacts.jsp" class="btn btn-sm btn-light w-100 fw-bold py-2" style="border-radius: 10px;">
                View All Transactions <i class="fas fa-arrow-right ms-2"></i>
            </a>
        </div>
    </div>
</div>
</div>
</div>

<%
    st.close(); con.close();
} catch(Exception e) { out.println(e); }
%>

</body>
</html>