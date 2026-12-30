
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList" %>
<%@ page import="com.bean.CustomerBean" %>

<%
    CustomerBean customer =
        (CustomerBean) session.getAttribute("customer");

    if (customer == null) {
        response.sendRedirect("CustomerLogin.html");
        return;
    }

    ArrayList<String[]> cartList =
        (ArrayList<String[]>) request.getAttribute("cartList");

    double grandTotal = 0;

    if (cartList == null) {
        cartList = new ArrayList<String[]>();
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Shopping Cart - N_Cart</title>

<style>
    * {
        box-sizing: border-box;
    }

    body {
        margin: 0;
        font-family: Arial, sans-serif;
        background: #f4f6f9;
    }

    .header {
        background: #172b4d;
        color: white;
        padding: 20px 40px;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .header h2 {
        margin: 0;
    }

    .header a {
        color: white;
        text-decoration: none;
        margin-left: 20px;
        font-weight: bold;
    }

    .container {
        width: 95%;
        max-width: 1200px;
        margin: 35px auto;
        background: white;
        padding: 25px;
        border-radius: 8px;
        box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    }

    h2 {
        color: #172b4d;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 20px;
    }

    th, td {
        padding: 12px;
        border: 1px solid #ddd;
        text-align: center;
    }

    th {
        background: #172b4d;
        color: white;
    }

    tr:nth-child(even) {
        background: #f2f5f8;
    }

    .quantity-input {
        width: 65px;
        padding: 8px;
        text-align: center;
        border: 1px solid #ccc;
        border-radius: 4px;
    }

    .btn {
        display: inline-block;
        padding: 10px 15px;
        background: #172b4d;
        color: white;
        text-decoration: none;
        border: none;
        border-radius: 5px;
        margin-top: 5px;
        cursor: pointer;
        font-size: 14px;
    }

    .update-btn {
        background: #2874f0;
    }

    .remove-btn {
        background: #dc3545;
    }

    .checkout-btn {
        background: #16803c;
        margin-left: 10px;
    }

    .btn:hover {
        opacity: 0.85;
    }

    .total {
        text-align: right;
        font-size: 21px;
        font-weight: bold;
        color: #172b4d;
        margin-top: 25px;
    }

    .empty {
        text-align: center;
        padding: 35px;
        color: #777;
        font-size: 18px;
    }

    .success {
        color: green;
        text-align: center;
        margin: 15px 0;
        font-weight: bold;
    }

    .error {
        color: red;
        text-align: center;
        margin: 15px 0;
        font-weight: bold;
    }

    .actions {
        display: flex;
        justify-content: space-between;
        align-items: center;
        flex-wrap: wrap;
        margin-top: 20px;
    }

    .quantity-form {
        display: inline;
    }
</style>
</head>

<body>

<div class="header">

    <h2>N_Cart - My Shopping Cart</h2>

    <div>
        <a href="CustomerHome.jsp">Home</a>
        <a href="viewCustomerProducts">Products</a>
        <a href="customerLogout">Logout</a>
    </div>

</div>

<div class="container">

    <h2>My Shopping Cart</h2>

    <% if ("1".equals(request.getParameter("success"))) { %>
        <p class="success">
            Cart updated successfully!
        </p>
    <% } %>

    <% if ("empty".equals(request.getParameter("error"))) { %>
        <p class="error">
            Your cart is empty. Please add products first.
        </p>
    <% } else if ("stock".equals(request.getParameter("error"))) { %>
        <p class="error">
            Insufficient stock. Please review your cart.
        </p>
    <% } else if ("failed".equals(request.getParameter("error"))) { %>
        <p class="error">
            Order placement failed. Please try again.
        </p>
    <% } else if ("1".equals(request.getParameter("error"))) { %>
        <p class="error">
            Unable to update cart. Check the available stock.
        </p>
    <% } else if ("invalid".equals(request.getParameter("error"))) { %>
        <p class="error">
            Please enter a valid quantity.
        </p>
    <% } %>

    <% if (cartList.isEmpty()) { %>

        <div class="empty">

            <p>Your shopping cart is empty.</p>

            <a href="viewCustomerProducts" class="btn">
                Continue Shopping
            </a>

        </div>

    <% } else { %>

        <table>

            <tr>
                <th>Cart ID</th>
                <th>Product Code</th>
                <th>Product Name</th>
                <th>Company</th>
                <th>Price</th>
                <th>Quantity</th>
                <th>Total Price</th>
                <th>Actions</th>
            </tr>

            <% for (String[] item : cartList) {

                double itemTotal =
                    Double.parseDouble(item[6]);

                grandTotal += itemTotal;
            %>

            <tr>

                <td><%= item[0] %></td>

                <td><%= item[1] %></td>

                <td><%= item[2] %></td>

                <td><%= item[3] %></td>

                <td>Rs. <%= item[4] %></td>

                <td>

                    <form action="updateCart"
                          method="post"
                          class="quantity-form">

                        <input type="hidden"
                               name="cartId"
                               value="<%= item[0] %>">

                        <input type="number"
                               name="quantity"
                               class="quantity-input"
                               value="<%= item[5] %>"
                               min="1"
                               required>

                        <button type="submit"
                                class="btn update-btn">
                            Update
                        </button>

                    </form>

                </td>

                <td>
                    Rs. <%= item[6] %>
                </td>

                <td>

                    <form action="updateCart"
                          method="post"
                          onsubmit="return confirm('Are you sure you want to remove this product?');">

                        <input type="hidden"
                               name="cartId"
                               value="<%= item[0] %>">

                        <input type="hidden"
                               name="quantity"
                               value="0">

                        <button type="submit"
                                class="btn remove-btn">
                            Remove
                        </button>

                    </form>

                </td>

            </tr>

            <% } %>

        </table>

        <div class="total">

            Grand Total: Rs.
            <%= String.format("%.2f", grandTotal) %>

        </div>

        <div class="actions">

            <a href="viewCustomerProducts" class="btn">
                Continue Shopping
            </a>

            <form action="checkout"
                  method="post"
                  onsubmit="return confirm('Are you sure you want to place this order?');">

                <button type="submit"
                        class="btn checkout-btn">
                    Place Order
                </button>

            </form>

        </div>

    <% } %>

</div>

</body>
</html>
