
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

    ArrayList<String[]> details =
        (ArrayList<String[]>) request.getAttribute("orderDetails");

    if (details == null || details.isEmpty()) {
        response.sendRedirect("customerOrderHistory");
        return;
    }

    String[] first = details.get(0);
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Details - N_Cart</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: #f3f4f6;
    margin: 0;
    padding: 0;
}

.container {
    width: 90%;
    max-width: 1100px;
    margin: 40px auto;
    background: white;
    padding: 25px;
    border-radius: 10px;
    box-shadow: 0 3px 12px rgba(0,0,0,0.1);
}

h2 {
    text-align: center;
    color: #222;
}

.order-info {
    background: #f0f4f8;
    padding: 18px;
    border-radius: 8px;
    margin-bottom: 25px;
    line-height: 2;
}

table {
    width: 100%;
    border-collapse: collapse;
}

th {
    background: #263b80;
    color: white;
    padding: 13px;
}

td {
    padding: 12px;
    border-bottom: 1px solid #ddd;
    text-align: center;
}

tr:hover {
    background: #f5f7fa;
}

.total {
    text-align: right;
    font-size: 20px;
    font-weight: bold;
    margin-top: 20px;
}

.status {
    color: #087b3e;
    font-weight: bold;
}

a {
    display: inline-block;
    background: #263b80;
    color: white;
    text-decoration: none;
    padding: 11px 20px;
    border-radius: 5px;
    margin-top: 20px;
}

a:hover {
    background: #18275b;
}
</style>
</head>

<body>

<div class="container">

    <h2>Order Details</h2>

    <div class="order-info">
        <strong>Order ID:</strong> <%= first[0] %><br>
        <strong>Order Date:</strong> <%= first[1] %><br>
        <strong>Order Status:</strong>
        <span class="status"><%= first[2] %></span>
    </div>

    <table>
        <tr>
            <th>Product Name</th>
            <th>Company</th>
            <th>Quantity</th>
            <th>Unit Price</th>
            <th>Total Price</th>
        </tr>

        <%
            for (String[] item : details) {
        %>
        <tr>
            <td><%= item[4] %></td>
            <td><%= item[5] %></td>
            <td><%= item[6] %></td>
            <td>Rs. <%= item[7] %></td>
            <td>Rs. <%= item[8] %></td>
        </tr>
        <%
            }
        %>
    </table>

    <div class="total">
        Grand Total: Rs. <%= first[3] %>
    </div>

    <a href="customerOrderHistory">Back to My Orders</a>
    <a href="CustomerHome.jsp">Customer Home</a>

</div>

</body>
</html>
