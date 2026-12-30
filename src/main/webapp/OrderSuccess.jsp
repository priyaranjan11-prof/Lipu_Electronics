```jsp
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.bean.CustomerBean" %>

<%
    CustomerBean customer =
        (CustomerBean) session.getAttribute("customer");

    if (customer == null) {
        response.sendRedirect("CustomerLogin.html");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Successful - N_Cart</title>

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
    }

    .header h2 {
        margin: 0;
    }

    .container {
        width: 90%;
        max-width: 650px;
        margin: 80px auto;
        padding: 45px 30px;
        background: white;
        text-align: center;
        border-radius: 10px;
        box-shadow: 0 2px 12px rgba(0,0,0,0.1);
    }

    .success-mark {
        width: 75px;
        height: 75px;
        line-height: 75px;
        margin: 0 auto 20px;
        border-radius: 50%;
        background: #e2f5e9;
        color: #16803c;
        font-size: 45px;
        font-weight: bold;
    }

    h1 {
        color: #16803c;
        margin-bottom: 15px;
    }

    p {
        color: #555;
        font-size: 17px;
        line-height: 1.6;
    }

    .customer {
        font-weight: bold;
        color: #172b4d;
    }

    .btn {
        display: inline-block;
        margin: 15px 8px 0;
        padding: 12px 22px;
        background: #172b4d;
        color: white;
        text-decoration: none;
        border-radius: 5px;
    }

    .btn:hover {
        background: #294b7a;
    }
</style>

</head>

<body>

<div class="header">
    <h2>N_Cart - Online Shopping</h2>
</div>

<div class="container">

    <div class="success-mark">&#10003;</div>

    <h1>Order Placed Successfully!</h1>

    <p>
        Thank you for shopping with N_Cart,
        <span class="customer">
            <%= customer.getName() %>
        </span>.
    </p>

    <p>
        Your order has been placed successfully.
        Your cart has been cleared.
    </p>

    <p>
        Order Status: <strong>PENDING</strong>
    </p>

    <a href="CustomerHome.jsp" class="btn">
        Go to Home
    </a>

    <a href="viewCustomerProducts" class="btn">
        Continue Shopping
    </a>

</div>

</body>
</html>
```