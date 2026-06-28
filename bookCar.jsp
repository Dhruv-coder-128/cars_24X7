<%@ page import="java.sql.*" %>
<%
/* ---------------- DB CONNECTION ---------------- */
Connection con = null;
String carName = "Car";
int priceDay = 0;
int carId = 0;

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/cars24","root","");

    if(request.getParameter("carId") != null) {
        carId = Integer.parseInt(request.getParameter("carId"));
    }

    PreparedStatement psCar = con.prepareStatement("SELECT car_name, price_day FROM cars WHERE id=?");
    psCar.setInt(1, carId);
    ResultSet rsCar = psCar.executeQuery();

    if (rsCar.next()) {
        carName = rsCar.getString("car_name");
        priceDay = rsCar.getInt("price_day");
    }
} catch(Exception e) {
    out.print("DB Error: " + e.getMessage());
}

/* ---------------- BOOKING INSERT ---------------- */
boolean bookingSuccess = false;
if ("POST".equalsIgnoreCase(request.getMethod())) {
    try {
        String name = request.getParameter("name");
        String mobile = request.getParameter("mobile");
        int days = Integer.parseInt(request.getParameter("days"));
        String startDate = request.getParameter("start_date");
        int finalPrice = priceDay * days;

        PreparedStatement ps = con.prepareStatement("INSERT INTO booking(nm, cno, car_id, car_name, price_day, start_date, days, `final-price`) VALUES (?,?,?,?,?,?,?,?)");
        ps.setString(1, name);
        ps.setString(2, mobile);
        ps.setInt(3, carId);
        ps.setString(4, carName);
        ps.setInt(5, priceDay);
        ps.setString(6, startDate);
        ps.setInt(7, days);
        ps.setInt(8, finalPrice);

        ps.executeUpdate();
        bookingSuccess = true;
    } catch(Exception e) {
        out.print("<script>alert('Error: " + e.getMessage() + "');</script>");
    }
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Book <%= carName %> | Cars 24X7</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    
    <style>
        body { 
            background: #f1f5f9; 
            height: 100vh; 
            display: flex; 
            flex-direction: column;
            overflow: hidden; 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .main-wrapper {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .booking-card {
            background: white;
            width: 100%;
            max-width: 900px;
            height: 520px;
            border-radius: 20px;
            display: flex;
            overflow: hidden;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
        }

        /* LEFT SIDE */
        .side-branding {
            flex: 1;
            background: #0f172a;
            color: white;
            padding: 50px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }
        
        .side-branding h1 { font-weight: 800; font-size: 2.5rem; color: #fff; margin-bottom: 10px; text-transform: capitalize; }
        .price-tag { font-size: 1.5rem; font-weight: 700; color: #fbbf24; margin-bottom: 30px; }
        .feature-item { font-size: 0.9rem; color: #94a3b8; margin-bottom: 12px; display: flex; align-items: center; }
        .feature-item i { color: #38bdf8; margin-right: 12px; }

        /* RIGHT SIDE */
        .form-side {
            flex: 1.2;
            padding: 50px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            background-color: #c8c8c8;
        }

        .form-side h2 { font-weight: 800; color: #1e293b; margin-bottom: 30px; }
        .form-label { font-size: 0.75rem; font-weight: 800; color: #64748b; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 8px; display: block; }
        
        .form-control { 
            border: 1.5px solid #e2e8f0; 
            background: #f8fafc;
            padding: 12px; 
            border-radius: 10px; 
            font-size: 0.95rem;
            margin-bottom: 20px;
        }
        .form-control:focus { border-color: #2563eb; background: #fff; box-shadow: none; outline: none; }

        .btn-confirm {
            background: #2563eb;
            color: white;
            border: none;
            padding: 15px;
            border-radius: 10px;
            font-weight: 700;
            width: 100%;
            transition: 0.3s;
            margin-top: 10px;
        }
        .btn-confirm:hover { background: #1d4ed8; transform: translateY(-2px); box-shadow: 0 10px 20px rgba(37, 99, 235, 0.2); }
    </style>
</head>
<body>

<%@ include file="header.jsp" %>

<div class="main-wrapper">
    <div class="booking-card">
        <div class="side-branding">
            <div class="mb-3"><span class="badge bg-primary rounded-pill px-3 py-2">Instant Booking</span></div>
            <h1><%= carName %></h1>
            <div class="price-tag">&#8377;<%= priceDay %><small style="font-size: 0.8rem; opacity: 0.7;"> / Day</small></div>
            
            <div class="feature-item"><i class="fas fa-check-circle"></i> Best Price Guaranteed</div>
            <div class="feature-item"><i class="fas fa-check-circle"></i> No Hidden Charges</div>
            <div class="feature-item"><i class="fas fa-check-circle"></i> 24/7 Customer Support</div>
        </div>

        <div class="form-side">
            <h2>Booking Details</h2>
            <form action="bookCar.jsp?carId=<%= carId %>" method="post">
                <label class="form-label">Full Name</label>
                <input type="text" name="name" class="form-control" placeholder="Your Name" required>

                <label class="form-label">Mobile Number</label>
                <input type="text" name="mobile" class="form-control" placeholder="Phone Number" required>

                <div class="row g-3">
                    <div class="col-7">
                        <label class="form-label">Start Date</label>
                        <input type="date" name="start_date" class="form-control" required>
                    </div>
                    <div class="col-5">
                        <label class="form-label">Days</label>
                        <input type="number" name="days" class="form-control" min="1" placeholder="Days" required>
                    </div>
                </div>

                <button type="submit" class="btn-confirm">
                    Confirm Reservation <i class="fas fa-arrow-right ms-2"></i>
                </button>
            </form>
        </div>
    </div>
</div>

<% if (bookingSuccess) { %>
<script>
    alert("Booking Success! Our team will contact you soon.");
    window.location.href = "index.jsp";
</script>
<% } %>

</body>
</html>