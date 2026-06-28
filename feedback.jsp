<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Cars 24x7</title>
    <link rel="stylesheet" href="bootstrap-5.3.3-dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="style.css">
</head>
<body>

<%@ include file="header.jsp" %>

<%
boolean feedbackSuccess = false;

if(request.getMethod().equalsIgnoreCase("POST")){
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String cno = request.getParameter("cno");
    String brand = request.getParameter("brand");
    String model = request.getParameter("model");
    String rating = request.getParameter("rating");
    String message = request.getParameter("message");

    try{
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection cn = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/cars24","root",""
        );

        PreparedStatement ps = cn.prepareStatement(
            "INSERT INTO feedback VALUES (NULL,?,?,?,?,?,?,?)"
        );

        ps.setString(1,name);
        ps.setString(2,email);
        ps.setString(3,cno);
        ps.setString(4,brand);
        ps.setString(5,model);
        ps.setString(6,rating);
        ps.setString(7,message);

        ps.executeUpdate();
        cn.close();
        feedbackSuccess = true;

    }catch(Exception e){
        out.println(e);
    }
}
%>

<h1 class="text-center card-heading-2">FEEDBACK</h1>

<section class="c24x7-feedback-section">
    <div class="c24x7-feedback-card">

        <h2>Cars 24X7 Feedback</h2>

        <form method="post">

            <div class="form-group">
                <label>Full Name *</label>
                <input type="text" name="name" required>
            </div>

            <div class="form-group">
                <label>Email Address *</label>
                <input type="email" name="email" required>
            </div>

            <div class="form-group">
                <label>Mobile Number *</label>
                <input type="tel" name="cno" pattern="[0-9]{10}" required>
            </div>

            <div class="form-group">
                <label>Car Brand *</label>
                <select name="brand" id="carBrand" onchange="updateModels()" required>
                    <option value="">-- Select Car Brand --</option>
                    <option>Maruti</option>
                    <option>Hyundai</option>
                    <option>Honda</option>
                    <option>Tata</option>
                    <option>Mahindra</option>
                    <option>Toyota</option>
                    <option>Kia</option>
                </select>
            </div>

            <div class="form-group">
                <label>Car Model *</label>
                <select name="model" id="carModel" required>
                    <option value="">-- Select Car Model --</option>
                </select>
            </div>

            <!-- Rating -->
            <div class="form-group">
                <label>Overall Rating *</label>
                <div class="rating-box-group">
                    <input type="radio" id="r5" name="rating" value="5" required>
                    <label for="r5">1 2 3 4 5</label>

                    <input type="radio" id="r4" name="rating" value="4">
                    <label for="r4">1 2 3 4</label>

                    <input type="radio" id="r3" name="rating" value="3">
                    <label for="r3">1 2 3</label>

                    <input type="radio" id="r2" name="rating" value="2">
                    <label for="r2">1 2</label>

                    <input type="radio" id="r1" name="rating" value="1">
                    <label for="r1">1</label>
                </div>
            </div>

            <div class="form-group">
                <label>Your Feedback *</label>
                <textarea name="message" rows="4" required></textarea>
            </div>

            <div class="form-checkbox">
                <input type="checkbox" required>
                <label>I agree to be contacted *</label>
            </div>

            <button class="submit-btn">Submit Feedback</button>

        </form>
    </div>
</section>

<%@ include file="footer.jsp" %>

<% if(feedbackSuccess){ %>
<script>
    alert("✅ Feedback submitted successfully!");
    window.location.href="index.jsp";
</script>
<% } %>

<script>
const carModels = {
    Maruti:["Swift","Baleno","Dzire"],
    Hyundai:["i10","i20","Creta"],
    Honda:["City","Amaze","Civic"],
    Tata:["Nexon","Punch","Safari"],
    Mahindra:["Thar","Scorpio","XUV700"],
    Toyota:["Innova","Fortuner"],
    Kia:["Seltos","Sonet"]
};

function updateModels(){
    let brand=document.getElementById("carBrand").value;
    let model=document.getElementById("carModel");
    model.innerHTML='<option value="">-- Select Car Model --</option>';
    if(carModels[brand]){
        carModels[brand].forEach(m=>{
            let o=document.createElement("option");
            o.value=m;
            o.text=m;
            model.appendChild(o);
        });
    }
}
</script>

</body>
</html>
