<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>

<head>
    <title>Cars 24x7</title>
    <link rel="stylesheet" href="bootstrap-5.3.3-dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="style.css">
    <style>
        body {
            background-image: url('images/pexels-pixabay-326259.jpg');
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            height: 100vh;
        }
    </style>
</head>

<body>

<%@ include file="header.jsp" %>

<%
boolean contactSuccess = false;

if (request.getMethod().equalsIgnoreCase("POST")) {

    String name = request.getParameter("name");
    String cno = request.getParameter("cno");
    String message = request.getParameter("message");

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection cn = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/cars24","root",""
        );

        PreparedStatement st = cn.prepareStatement(
            "INSERT INTO contact_us VALUES (NULL,?,?,?)"
        );

        st.setString(1, name);
        st.setString(2, cno);
        st.setString(3, message);

        st.executeUpdate();

        st.close();
        cn.close();

        contactSuccess = true;

    } catch(Exception e) {
        out.println(e);
    }
}
%>

<h1 class="text-center card-heading-2">Contact Us</h1>

<div class="overlay"></div>

<div class="container d-flex justify-content-center align-items-center vh-100">
    <div class="col-md-6 contact-form-container">

        <form method="post">

            <div class="mb-3">
                <label for="name" class="form-label">Full Name</label>
                <input type="text"
                       class="form-control"
                       id="name"
                       placeholder="Enter your full name"
                       name="name"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">Contact Number</label>
                <input type="tel"
                       class="form-control"
                       placeholder="Enter your Contact No"
                       name="cno"
                       required>
            </div>

            <div class="mb-3">
                <label for="message" class="form-label">Message</label>
                <textarea class="form-control"
                          id="message"
                          rows="4"
                          placeholder="Enter your message"
                          name="message"
                          required></textarea>
            </div>

            <button type="submit" class="btn btn-secondary final-btn w-100">
                Submit
            </button>

        </form>
    </div>
</div>

<%@ include file="footer.jsp" %>

<!-- SUCCESS CONFIRMATION -->
<% if(contactSuccess) { %>
<script>
    alert("Message sent successfully!");
    window.location.href = "index.jsp";
</script>
<% } %>

<script src="bootstrap-5.3.3-dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
