<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.fooddelivery.model.MenuItem" %>
<%@ page import="com.fooddelivery.model.Restaurant" %>
<html>
<head>
    <title>Menu</title>
    <link rel="stylesheet" href="css/style.css?v=2">
</head>
<body>
    <div class="page-wrapper">
        <%
            Restaurant restaurant = (Restaurant) request.getAttribute("restaurant");
            List<MenuItem> menuItems = (List<MenuItem>) request.getAttribute("menuItems");
        %>

        <% if (restaurant == null) { %>
            <p style="color:#fff;">Restaurant not found.</p>
        <% } else { %>
            <div class="menu-header-row">
                <h1><%= restaurant.getName() %></h1>
                <a href="cart" class="cart-link">🛒 View Cart</a>
            </div>
            <p style="color:#fff; margin-bottom:24px;">
                <span class="cuisine-tag"><%= restaurant.getCuisine() %></span>
                &nbsp;<%= restaurant.getAddress() %>
            </p>

            <% if (menuItems == null || menuItems.isEmpty()) { %>
                <p style="color:#fff;">No menu items available.</p>
            <% } else { %>
                <div class="grid-container">
                    <% for (MenuItem item : menuItems) { %>
                        <div class="item-card">
                            <div class="menu-item-row">
                                <h3><%= item.getItemName() %></h3>
                                <span class="price-tag">₹<%= item.getPrice() %></span>
                            </div>
                            <p><%= item.getDescription() %></p>
                            <form action="add-to-cart" method="post">
                                <input type="hidden" name="itemId" value="<%= item.getItemId() %>"/>
                                <input type="hidden" name="restaurantId" value="<%= restaurant.getRestaurantId() %>"/>
                                <button type="submit" class="add-cart-btn">Add to Cart</button>
                            </form>
                        </div>
                    <% } %>
                </div>
            <% } %>
        <% } %>

        <br/>
        <p class="link-text"><a href="restaurants">← Back to Restaurants</a></p>
    </div>
</body>
</html>