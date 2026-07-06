<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.fooddelivery.model.User" %>
<%
    User user = (User) session.getAttribute("loggedInUser");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<html>
<head>
    <title>Home</title>
    <link rel="stylesheet" href="css/style.css?v=2">
</head>
<body>
    <div class="glass-card">
        <h2>Welcome, <%= user.getName() %>!</h2>
        <p>You are logged in as <%= user.getEmail() %>.</p>
        <p class="link-text"><a href="restaurants">Browse Restaurants</a></p>
        <p class="link-text"><a href="order-history">My Orders</a></p>
        <p class="link-text"><a href="login">Logout (temporary — proper logout comes later)</a></p>
    </div>
</body>
</html>