<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.fooddelivery.model.Order" %>
<html>
<head>
    <title>Order History</title>
    <link rel="stylesheet" href="css/style.css?v=2">
</head>
<body>
    <div class="page-wrapper">
        <h1>Your Past Orders</h1>

        <%
            List<Order> orders = (List<Order>) request.getAttribute("orders");
        %>

        <% if (orders == null || orders.isEmpty()) { %>
            <p style="color:#fff;">You haven't placed any orders yet.</p>
        <% } else { %>
            <div class="grid-container">
                <% for (Order o : orders) { %>
                    <div class="item-card">
                        <div class="menu-item-row">
                            <h3>Order #<%= o.getOrderId() %></h3>
                            <span class="price-tag">₹<%= o.getTotalAmount() %></span>
                        </div>
                        <p>Status: <%= o.getStatus() %></p>
                        <p>Placed on: <%= o.getOrderDate() %></p>
                        <a href="order-details?orderId=<%= o.getOrderId() %>" class="link-text">View Details →</a>
                    </div>
                <% } %>
            </div>
        <% } %>

        <br/>
        <p class="link-text"><a href="home.jsp">← Back to Home</a></p>
    </div>
</body>
</html>