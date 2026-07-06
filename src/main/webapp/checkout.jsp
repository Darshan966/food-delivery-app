<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Checkout</title>
    <link rel="stylesheet" href="css/style.css?v=2">
</head>
<body>
    <div class="page-wrapper">
        <h1>Checkout</h1>

        <% if (request.getAttribute("error") != null) { %>
            <p style="color:red;"><%= request.getAttribute("error") %></p>
        <% } %>

        <form action="checkout" method="post">
            <label style="color:#fff;">Delivery Address:</label><br/>
            <input type="text" name="address" required style="width:300px; padding:8px; margin:8px 0;"/><br/>

            <label style="color:#fff;">Payment Method:</label><br/>
            <select name="paymentMethod" style="padding:8px; margin:8px 0;">
                <option value="Cash on Delivery">Cash on Delivery</option>
                <option value="Card">Card</option>
                <option value="UPI">UPI</option>
            </select><br/><br/>

            <button type="submit" class="add-cart-btn">Place Order</button>
        </form>

        <p class="link-text"><a href="cart">← Back to Cart</a></p>
    </div>
</body>
</html>