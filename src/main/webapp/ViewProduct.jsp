
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.bean.ProductBean" %>

<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("AdminLogin.html");
        return;
    }

    List<ProductBean> products =
        (List<ProductBean>) request.getAttribute("products");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>LIPU ELECTRONICS - View Products</title>

<style>
* {
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: linear-gradient(135deg, #eaf1ff, #f5f7fb);
    margin: 0;
    padding: 30px 20px;
    color: #263238;
}

.header {
    text-align: center;
    margin-bottom: 25px;
}

.header h1 {
    color: #183b70;
    font-size: 30px;
    margin-bottom: 8px;
}

.header p {
    color: #68778b;
    margin: 0;
    font-size: 14px;
}

.container {
    max-width: 1150px;
    margin: auto;
    background: white;
    padding: 25px;
    border-radius: 14px;
    box-shadow: 0 8px 25px rgba(0, 0, 0, 0.09);
}

.table-heading {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 12px;
    margin-bottom: 20px;
}

h2 {
    color: #263a5b;
    margin: 0;
    font-size: 22px;
}

.product-count {
    background: #e8f0ff;
    color: #2455a4;
    padding: 8px 15px;
    border-radius: 20px;
    font-size: 13px;
    font-weight: bold;
}

.table-wrapper {
    width: 100%;
    overflow-x: auto;
    border-radius: 9px;
}

table {
    width: 100%;
    min-width: 750px;
    border-collapse: collapse;
}

th {
    background: #263f6b;
    color: white;
    padding: 15px 12px;
    font-size: 14px;
    text-align: center;
    white-space: nowrap;
}

td {
    padding: 14px 12px;
    border-bottom: 1px solid #e8edf4;
    text-align: center;
    font-size: 13px;
    color: #46546a;
}

tbody tr {
    transition: background 0.2s;
}

tbody tr:nth-child(even) {
    background: #f7f9fc;
}

tbody tr:hover {
    background: #eaf2ff;
}

.product-code {
    color: #2455a4;
    font-weight: bold;
}

.price {
    color: #16804a;
    font-weight: bold;
}

.action-buttons {
    display: flex;
    justify-content: center;
    align-items: center;
    gap: 8px;
    white-space: nowrap;
}

.edit-btn,
.delete-btn {
    display: inline-block;
    padding: 9px 14px;
    border-radius: 6px;
    color: white;
    text-decoration: none;
    font-size: 12px;
    transition: 0.2s;
}

.edit-btn {
    background: #2563c7;
}

.edit-btn:hover {
    background: #174a9b;
    transform: translateY(-2px);
}

.delete-btn {
    background: #dc3545;
}

.delete-btn:hover {
    background: #b82030;
    transform: translateY(-2px);
}

.empty {
    padding: 35px;
    text-align: center;
    color: #778399;
    font-size: 15px;
}

.back {
    display: inline-block;
    margin-top: 25px;
    padding: 11px 20px;
    background: #263f6b;
    color: white;
    text-decoration: none;
    border-radius: 7px;
    font-size: 14px;
    transition: 0.2s;
}

.back:hover {
    background: #172d50;
    transform: translateY(-2px);
}

.footer {
    text-align: center;
    margin-top: 25px;
    color: #8993a3;
    font-size: 12px;
}

@media (max-width: 600px) {
    body {
        padding: 20px 10px;
    }

    .container {
        padding: 15px;
    }

    .header h1 {
        font-size: 24px;
    }
}
</style>
</head>

<body>

<div class="header">
    <h1>LIPU ELECTRONICS</h1>
    <p>Admin Panel | Product Management</p>
</div>

<div class="container">

    <div class="table-heading">
        <h2>Available Products</h2>

        <span class="product-count">
            Total Products: <%= products == null ? 0 : products.size() %>
        </span>
    </div>

    <div class="table-wrapper">
        <table>
            <thead>
                <tr>
                    <th>Product Code</th>
                    <th>Product Name</th>
                    <th>Company</th>
                    <th>Price</th>
                    <th>Quantity</th>
                    <th>Action</th>
                </tr>
            </thead>

            <tbody>
            <%
                if (products != null && !products.isEmpty()) {
                    for (ProductBean p : products) {
            %>
                <tr>
                    <td class="product-code"><%= p.getPcode() %></td>
                    <td><%= p.getPname() %></td>
                    <td><%= p.getPcompany() %></td>
                    <td class="price">₹ <%= p.getPprice() %></td>
                    <td><%= p.getPqty() %></td>

                    <td>
                        <div class="action-buttons">

                            <a class="edit-btn"
                               href="editProduct?pcode=<%= p.getPcode() %>">
                                Edit
                            </a>

                            <a class="delete-btn"
                               href="deleteProduct?pcode=<%= p.getPcode() %>"
                               onclick="return confirm('Are you sure you want to delete this product?');">
                                Delete
                            </a>

                        </div>
                    </td>
                </tr>
            <%
                    }
                } else {
            %>
                <tr>
                    <td colspan="6" class="empty">
                        No Products Available
                    </td>
                </tr>
            <%
                }
            %>
            </tbody>
        </table>
    </div>

    <a href="AdminHome.jsp" class="back">Back to Dashboard</a>

</div>

<div class="footer">
    &copy; 2026 LIPU ELECTRONICS. All Rights Reserved.
</div>

</body>
</html>
