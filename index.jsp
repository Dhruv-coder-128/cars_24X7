<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cars 24x7</title>

    <link rel="stylesheet" href="bootstrap-5.3.3-dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="style.css">

    <!-- AI Assistant Style -->
    <style>
        #aiButton {
            position: fixed;
            bottom: 25px;
            right: 25px;
            width: 60px;
            height: 60px;
            border-radius: 50%;
            font-size: 24px;
            border: none;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.3);
            z-index: 9999;
        }

        #aiChat {
            position: fixed;
            bottom: 100px;
            right: 25px;
            width: 320px;
            background: white;
            border-radius: 10px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
            display: none;
            z-index: 9999;
        }

        #aiHeader {
            background: #0d6efd;
            color: white;
            padding: 10px;
            border-radius: 10px 10px 0 0;
            font-weight: bold;
        }

        #aiMessages {
            height: 250px;
            overflow-y: auto;
            padding: 10px;
            font-size: 14px;
        }

        #aiInput {
            display: flex;
            border-top: 1px solid #ddd;
        }

        #aiInput input {
            flex: 1;
            border: none;
            padding: 10px;
            outline: none;
        }

        #aiInput button {
            border: none;
            background: #0d6efd;
            color: white;
            padding: 10px 15px;
        }
    </style>

</head>

<body>

    <%@ include file="header.jsp" %>

        <%@ page import="java.sql.*" %>


            <!-- OFFER BAR -->

            <div class="offer-bar">
                <div class="offer-track" id="offerTrack">
                    <% Class.forName("com.mysql.cj.jdbc.Driver"); Connection
                        con=DriverManager.getConnection( "jdbc:mysql://localhost:3306/cars24" ,"root","" ); Statement
                        st=con.createStatement(); ResultSet
                        rs=st.executeQuery( "SELECT offer_text FROM offers WHERE is_active=1" ); while(rs.next()){ %>
                        <span class="offer-item">
                            <%= rs.getString("offer_text") %>
                        </span>
                        <% } rs.close(); st.close(); con.close(); %>
                </div>
            </div>
            <script>
                const track = document.getElementById("offerTrack");
                track.innerHTML += track.innerHTML;
            </script>

            <!-- HERO SECTION -->

            <div class="hero-main container-fluid">
                <div class="row">
                    <div class="col-5 p-3">
                        <h1 class="hero-head">Drive </h1>
                        <h1 class="hero-head" id="slogan"><u id="line">Your Dream <br>Car</u></h1>
                        <h1 class="hero-head">Today</h1>
                    </div>
                    <div class="col-7 hero-div">
                        <img src="images/cars/hero section/kindpng_2027865.png" class="hero img-fluid" alt="Hero Car">
                    </div>
                </div>
            </div>

            <!-- Available Company Section -->
            <h1 class="card-heading-2" id="acom">Available Company</h1>

            <!-- Company Logos -->
            <div class="logo-main">
                <div class="container-fluid">
                    <div class="row justify-content-center">
                        <div class="col-3 text-center p-3 logo-div">
                            <div>
                                <img src="images/cars/car-logo/10bca004-b88b-465f-9f77-0eb7da2d7baaRENAULTnew.webp"
                                    class="logo-img logo-hover img-fluid" id="ford" alt="Renault">
                            </div>

                        </div>
                        <div class="col-3 text-center p-3 logo-div">
                            <div>
                                <img src="images/cars/car-logo/pngegg.png" class="logo-img logo-hover img-fluid"
                                    alt="Maruti Suzuki">
                            </div>

                        </div>
                        <div class="col-3 text-center p-3 logo-div">

                            <img src="images/cars/car-logo/3aae5d3e-a633-4ea5-8157-ad8f4d5fb79cVOLKSWAGENnew.webp"
                                class="logo-img logo-hover img-fluid" alt="Volkswagen">
                        </div>
                        <div class="col-3 text-center p-3 logo-div">

                            <img src="images/cars/car-logo/6c77d5ff-f3be-4c85-a870-6b1a2b2957f9Mahindranew.webp"
                                class="logo-img logo-hover img-fluid" alt="Mahindra">
                        </div>
                        <div class="col-3 text-center p-3 logo-div">

                            <img src="images/cars/car-logo/b391b164-ebad-421a-9c8d-164c2adfb58dHONDAnew.webp"
                                class="logo-img logo-hover img-fluid" alt="Honda">
                        </div>
                        <div class="col-3 text-center p-3 logo-div">

                            <img src="images/cars/car-logo/367e8bfe8b319399994a48fcb83c30bb.png"
                                class="logo-img logo-hover img-fluid" alt="Hyundai">
                        </div>
                        <div class="col-3 text-center p-3 logo-div">

                            <img src="images/cars/car-logo/c3bdf66b-e0b8-4d33-80dc-4f931e15b23eNISSANnew.webp"
                                class="logo-img logo-hover img-fluid" alt="Nissan">
                        </div>
                        <div class="col-3 text-center p-3 logo-div">

                            <img src="images/cars/car-logo/tata (1).png" class="logo-img logo-hover img-fluid"
                                alt="Tata">
                        </div>
                    </div>
                </div>
            </div>

            <!-- FEATURED CARS -->

            <h1 class="card-heading-2 text-center">Featured Cars</h1>
            <div class="feature-card py-4">
                <div class="container">
                    <div class="row g-4">
                        <!-- CAR 1 -->

                        <div class="col-12 col-md-6 col-lg-4">
                            <div class="card feature-car">
                                <img src="images/cars/endeavour.webp" class="card-img-top img-fluid">
                                <div class="card-body">
                                    <h5 class="feature-title">
                                        Ford Endeavour
                                    </h5>
                                    <a href="endeavour.jsp" class="btn btn-dark w-100">
                                        Explore
                                    </a>
                                </div>
                            </div>
                        </div>

                        <!-- CAR 2 -->

                        <div class="col-12 col-md-6 col-lg-4">
                            <div class="card feature-car">
                                <img src="images/cars/compass.webp" class="card-img-top img-fluid">
                                <div class="card-body">
                                    <h5 class="feature-title">
                                        Jeep Compass
                                    </h5>
                                    <a href="compass.jsp" class="btn btn-dark w-100">
                                        Explore
                                    </a>
                                </div>
                            </div>
                        </div>

                        <!-- CAR 3 -->

                        <div class="col-12 col-md-6 col-lg-4">
                            <div class="card feature-car">
                                <img src="images/cars/civic.webp" class="card-img-top img-fluid">
                                <div class="card-body">
                                    <h5 class="feature-title">
                                        Honda Civic
                                    </h5>
                                    <a href="civic.jsp" class="btn btn-dark w-100">
                                        Explore
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Membership Plans -->
            <h1 class="card-heading-2" id="company">Membership Plans</h1>
            <div class="membership">
                <div class="p-5">

                    <div class="row justify-content-center ">
                        <!-- Basic Plan -->
                        <div class="col-12 col-md-4 mb-4">
                            <div class="membership-card plan">
                                <div class="membership-header">
                                    <h2>For occasional drivers</h2>
                                </div>
                                <div class="membership-price">5999&#8377;/month</div>
                                <ul class="membership-list">
                                    <li>Min 5% Discount on Car Price</li>
                                    <li>Free Road Side Assistance upto(100km)</li>
                                    <!-- <li>After that per km 4&#8377; charge will be applied</li> -->
                                    <li>Pickup Drop Available on Charge</li>
                                    <li>Basic Support</li>
                                    <li>Weekly Discounts</li>
                                </ul>
                                <button class="btn btn-dark mt-3 text-center">Choose Plan</button>
                            </div>
                        </div>
                        <!-- Standard Plan -->
                        <div class="col-12 col-md-4 mb-4">
                            <div class="membership-card plan standard">
                                <div class="membership-header">
                                    <h2>Perfect balance of price & comfort</h2>
                                </div>
                                <div class="membership-price">9999&#8377;/month</div>
                                <ul class="membership-list">
                                    <li>Min 10% Discount on Car Price</li>
                                    <li>Free Road Side assistance</li>
                                    <li>Pickup And Drop Service Available</li>
                                    <li>Priority Support</li>
                                    <li>Access to Some Exclusive Cars</li>
                                </ul>
                                <button class="btn btn-dark mt-3">Choose Plan</button>
                            </div>
                        </div>
                        <!-- Premium Plan -->
                        <div class="col-12 col-md-4 mb-4">
                            <div class="membership-card plan">
                                <div class="membership-header">
                                    <h2>You don't compromise</h2>
                                </div>
                                <div class="membership-price">14999&#8377;/month</div>
                                <ul class="membership-list">
                                    <li>Min 15% Discount on Car Price</li>
                                    <li>Free Road Side Assistance</li>
                                    <li>Premium Pickup and Drop Service</li>
                                    <li>24/7 Premium Support</li>
                                    <li>Access to Exclusive Cars</li>
                                </ul>
                                <button class="btn btn-dark mt-3">Choose Plan</button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <%@ include file="footer.jsp" %>

                <!-- AI CHAT BUTTON -->

                <button id="aiButton" onclick="toggleAI()">
                    <img src="images/file.png" alt="AI Chat"
                        style="width: 70px; height: 70px; margin-top: -5px; margin-left: -9px; border-radius: 50%;">
                </button>

                <!-- AI CHAT BOX -->

                <div id="aiChat">
                    <div id="aiHeader">
                        Cars24x7 Assistant
                    </div>
                    <div id="aiMessages"></div>
                    <div id="aiInput">
                        <input type="text" id="aiQuestion" placeholder="Ask about cars...">
                        <button onclick="sendAI()">
                            Send
                        </button>
                    </div>
                </div>

                <!-- AI CHAT SCRIPT -->

                <script>
                    function toggleAI() {
                        let chat = document.getElementById("aiChat");
                        if (chat.style.display === "none" || chat.style.display === "") {
                            chat.style.display = "block";
                        }
                        else {
                            chat.style.display = "none";
                        }
                    }
                    function sendAI() {
                        let q = document.getElementById("aiQuestion").value;
                        if (q.trim() === "") return;
                        let box = document.getElementById("aiMessages");
                        box.innerHTML += "<div><b>You:</b> " + q + "</div>";
                        document.getElementById("aiQuestion").value = "";

                        fetch("AiServlet", {
                            method: "POST",
                            headers: {
                                "Content-Type": "application/x-www-form-urlencoded"
                            },
                            body: "question=" + encodeURIComponent(q)
                        })

                            .then(res => res.text())
                            .then(data => {
                                box.innerHTML += "<div><b>AI:</b> " + data + "</div>";
                                box.scrollTop = box.scrollHeight;
                            });
                    }

                </script>

                <script src="bootstrap-5.3.3-dist/js/bootstrap.min.js"></script>

</body>

</html>