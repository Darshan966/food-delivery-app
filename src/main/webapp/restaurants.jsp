<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.fooddelivery.model.Restaurant" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Restaurants</title>
    <link rel="stylesheet" href="css/style.css?v=3">
</head>

<body>

<div class="page-wrapper">

    <h1>Hungry? Your favorites, delivered.</h1>

    <div class="hero-search">
        <input type="text" placeholder="Search restaurants or cuisines..." disabled />
    </div>

<%
List<Restaurant> restaurants = (List<Restaurant>) request.getAttribute("restaurants");
%>

<% if (restaurants == null || restaurants.isEmpty()) { %>

    <p style="color:white;">No restaurants available right now.</p>

<% } else { %>

<div class="grid-container">

<%
for (Restaurant r : restaurants) {

    String imageName = "default.jpg";

    switch (r.getName()) {

        case "Spice Villa":
            imageName = "1.jpg";
            break;

        case "Pizza Hub":
            imageName = "2.jpg";
            break;

        case "Dragon Wok":
            imageName = "3.jpg";
            break;

        case "South Spice":
            imageName = "4.jpg";
            break;

        case "Burger Point":
            imageName = "5.jpg";
            break;

        case "Curry Leaf":
            imageName = "6.jpg";
            break;

        case "Tandoori Nights":
            imageName = "7.jpg";
            break;

        case "Sushi Central":
            imageName = "8.jpg";
            break;

        case "Punjabi Tadka":
            imageName = "9.jpg";
            break;

        case "Green Bowl":
            imageName = "10.jpg";
            break;
    }
%>

    <div class="item-card">

        <a href="menu?restaurantId=<%= r.getRestaurantId() %>" style="text-decoration:none; color:inherit;">

            <img src="images/<%= imageName %>"
                 class="restaurant-img"
                 alt="<%= r.getName() %>">

            <span class="cuisine-tag">
                <%= r.getCuisine() %>
            </span>

            <h3><%= r.getName() %></h3>

            <p><%= r.getAddress() %></p>

        </a>

    </div>

<%
}
%>

</div>

<%
}
%>

</div>

</body>
</html>