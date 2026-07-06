<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.fooddelivery.model.CartItem" %>
<html>
<head>
    <title>Your Cart</title>
    <link rel="stylesheet" href="css/style.css?v=2">
</head>
<body>
    <div class="page-wrapper">
        <h1>Your Cart</h1>

        <%
            List<CartItem> cart = (List<CartItem>) request.getAttribute("cart");
            double total = 0;
        %>

        <% if (cart == null || cart.isEmpty()) { %>
            <p style="color:#fff;">Your cart is empty.</p>
        <% } else { %>
            <div class="grid-container">
                <%
                    for (CartItem ci : cart) {
                        total += ci.getSubtotal();
                %>
                    <div class="item-card">
                        <div class="menu-item-row">
                            <h3><%= ci.getMenuItem().getItemName() %></h3>
                            <span class="price-tag">₹<%= ci.getSubtotal() %></span>
                        </div>
                        <p>Qty: <%= ci.getQuantity() %> × ₹<%= ci.getMenuItem().getPrice() %></p>
                    </div>
                <% } %>
            </div>

            <h2 style="color:#fff; margin-top:20px;">Total: ₹<%= total %></h2>
            <p class="link-text"><a href="checkout">Proceed to Checkout →</a></p>
        <% } %>

        <br/>
        <p class="link-text"><a href="restaurants">← Back to Restaurants</a></p>
    </div>
</body>
</html>