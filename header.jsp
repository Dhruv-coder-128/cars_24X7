<%@ page contentType="text/html;charset=UTF-8" %>
<%
    // Current page nu naam melavva mate nu logic
    String uri = request.getRequestURI();
    String currentPage = uri.substring(uri.lastIndexOf("/") + 1);
%>

<!DOCTYPE html>
<html>
<head>
    <title>Cars 24X7</title>
    <link rel="stylesheet" href="style.css">
    <script defer src="theme.js"></script>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css">
    <style>
        .nav-link.active-page {
            color: rgb(255, 255, 255) !important; 
            font-weight: bold;
        }
    </style>
</head>

<body>
    <nav class="navbar navbar-expand-lg navbar-dark sticky-top">
        <div class="container-fluid">
            <a class="navbar-brand" href="index.jsp">
                <img src="images/file.png" class="logo" alt="">
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
                data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent"
                aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarSupportedContent">
                <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                    <li class="nav-item">
                        <a class="nav-link link-ul <%= currentPage.equals("index.jsp") || currentPage.equals("") ? "active-page" : "" %>" href="index.jsp">Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link link-ul <%= currentPage.equals("available-cars.jsp") ? "active-page" : "" %>" href="available-cars.jsp">Available Cars</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link link-ul <%= currentPage.equals("contactus.jsp") ? "active-page" : "" %>" href="contactus.jsp">Contact Us</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link link-ul <%= currentPage.equals("feedback.jsp") ? "active-page" : "" %>" href="feedback.jsp">Feedback</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link link-ul <%= currentPage.equals("aboutus.jsp") ? "active-page" : "" %>" href="aboutus.jsp">About Us</a>
                    </li>
                </ul>
            </div>
            <div class="text-end">
                <% Boolean hideToggle = (Boolean) request.getAttribute("hideThemeToggle"); %>

                <% if(hideToggle == null || !hideToggle) { %>
                    <button id="themeToggle" class="btn btn-outline-warning">
                        <i class="bi bi-moon-fill"></i>
                    </button>
                <% } %>
                <a href="login.jsp" class="btn btn-outline-light ms-3 ">
                    <i class="fa-solid fa-user-shield"></i> Admin Login
                </a>
            </div>
        </div>
    </nav>