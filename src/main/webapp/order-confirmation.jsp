<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.fooddelivery.model.Order" %>
<%@ page import="com.fooddelivery.model.OrderItem" %>
<html>
<head>
    <title>Order Confirmed</title>
    <link rel="stylesheet" href="css/style.css?v=2">
</head>
<body>
    <div class="page-wrapper">
        <h1>🎉 Order Placed!</h1>

        <%
            Order order = (Order) request.getAttribute("order");
            List<OrderItem> items = (List<OrderItem>) request.getAttribute("items");
        %>

        <p style="color:#fff;">Order #<%= order.getOrderId() %> — Status: <%= order.getStatus() %></p>
        <p style="color:#fff;">Delivering to: <%= order.getDeliveryAddress() %></p>
        <p style="color:#fff;">Payment: <%= order.getPaymentMethod() %></p>

        <div class="grid-container">
            <% for (OrderItem oi : items) { %>
                <div class="item-card">
                    <div class="menu-item-row">
                        <h3><%= oi.getItemName() %></h3>
                        <span class="price-tag">₹<%= oi.getSubtotal() %></span>
                    </div>
                    <p>Qty: <%= oi.getQuantity() %></p>
                </div>
            <% } %>
        </div>

        <h2 style="color:#fff;">Total: ₹<%= order.getTotalAmount() %></h2>

        <p class="link-text"><a href="restaurants">← Order from another restaurant</a></p>
    </div>
</body>
</html>