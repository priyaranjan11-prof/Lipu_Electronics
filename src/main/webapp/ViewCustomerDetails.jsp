
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("AdminLogin.html");
        return;
    }

    String[] customer = (String[]) request.getAttribute("customer");

    if (customer == null) {
        response.sendRedirect("adminCustomers");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Customer Details - N_Cart</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background: #f1f3f6;
        margin: 0;
        padding: 30px;
    }

    .container {
        max-width: 650px;
        margin: 30px auto;
        background: white;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 3px 12px rgba(0,0,0,0.1);
    }

    h2 {
        text-align: center;
        color: #2874f0;
        margin-bottom: 25px;
    }

    .detail {
        padding: 12px;
        border-bottom: 1px solid #ddd;
    }

    .detail strong {
        display: inline-block;
        width: 150px;
        color: #333;
    }

    .back {
        display: inline-block;
        margin-top: 25px;
        padding: 10px 20px;
        background: #2874f0;
        color: white;
        text-decoration: none;
        border-radius: 5px;
    }

    .back:hover {
        background: #1558c0;
    }
</style>
</head>

<body>

<div class="container">

    <h2>Customer Details</h2>

    <div class="detail">
        <strong>Customer ID:</strong>
        <%= customer[0] %>
    </div>

    <div class="detail">
        <strong>Name:</strong>
        <%= customer[1] %>
    </div>

    <div class="detail">
        <strong>Date of Birth:</strong>
        <%= customer[2] == null ? "" : customer[2] %>
    </div>

    <div class="detail">
        <strong>Mobile:</strong>
        <%= customer[3] %>
    </div>

    <div class="detail">
        <strong>Email:</strong>
        <%= customer[4] %>
    </div>

    <div class="detail">
        <strong>Address:</strong>
        <%= customer[5] == null ? "" : customer[5] %>
    </div>

    <div class="detail">
        <strong>Aadhaar:</strong>
        <%= customer[6] %>
    </div>

    <div class="detail">
        <strong>PAN:</strong>
        <%= customer[7] %>
    </div>

    <div class="detail">
        <strong>Username:</strong>
        <%= customer[8] %>
    </div>

    <a href="adminCustomers" class="back">Back to Customers</a>

</div>

</body>
</html>
