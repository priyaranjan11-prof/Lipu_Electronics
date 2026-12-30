
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.bean.ProductBean" %>

<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("AdminLogin.html");
        return;
    }

    ProductBean p = (ProductBean) request.getAttribute("product");

    if (p == null) {
        response.sendRedirect("viewProducts");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Product - N_Cart</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: #f1f3f6;
    margin: 0;
    padding: 30px;
}

.container {
    width: 420px;
    margin: 30px auto;
    background: white;
    padding: 30px;
    border-radius: 10px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.12);
}

h2 {
    text-align: center;
    color: #2874f0;
    margin-bottom: 25px;
}

label {
    display: block;
    margin-bottom: 7px;
    font-weight: bold;
}

input {
    width: 100%;
    padding: 11px;
    margin-bottom: 18px;
    border: 1px solid #ccc;
    border-radius: 5px;
    box-sizing: border-box;
}

button {
    width: 100%;
    padding: 12px;
    background: #2874f0;
    color: white;
    border: none;
    border-radius: 5px;
    font-size: 16px;
    cursor: pointer;
}

button:hover {
    background: #1558c0;
}

.back {
    display: block;
    text-align: center;
    margin-top: 20px;
    color: #2874f0;
    text-decoration: none;
}
</style>
</head>

<body>

<div class="container">

    <h2>Edit Product</h2>

    <form action="updateProduct" method="post">

        <label>Product Code</label>
        <input type="text" name="pcode"
               value="<%= p.getPcode() %>" readonly>

        <label>Product Name</label>
        <input type="text" name="pname"
               value="<%= p.getPname() %>" required>

        <label>Company</label>
        <input type="text" name="pcompany"
               value="<%= p.getPcompany() %>" required>

        <label>Price</label>
        <input type="number" name="pprice"
               value="<%= p.getPprice() %>" min="0" step="0.01" required>

        <label>Quantity</label>
        <input type="number" name="pqty"
               value="<%= p.getPqty() %>" min="0" required>

        <button type="submit">Update Product</button>

    </form>

    <a href="viewProducts" class="back">Back to Products</a>

</div>

</body>
</html>
