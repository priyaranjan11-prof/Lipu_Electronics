

<%@ page import="java.util.ArrayList" %>
<%@ page import="com.bean.ProductBean" %>
<%@ page import="com.bean.CustomerBean" %>

<%
    CustomerBean customer =
        (CustomerBean) session.getAttribute("customer");

    if (customer == null) {
        response.sendRedirect("CustomerLogin.html");
        return;
    }

    ArrayList<ProductBean> productList =
        (ArrayList<ProductBean>) request.getAttribute("productList");

    if (productList == null) {
        response.sendRedirect("viewCustomerProducts");
        return;
    }

    String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Customer Products - LIPU ELECTRONICS</title>

<style>
    * {
        box-sizing: border-box;
    }

    body {
        margin: 0;
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #eaf1ff, #f5f8ff);
        color: #263b63;
    }

    .navbar {
        background: linear-gradient(135deg, #1e3c72, #2874f0);
        color: white;
        padding: 20px 5%;
        display: flex;
        justify-content: space-between;
        align-items: center;
        flex-wrap: wrap;
        gap: 15px;
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.15);
    }

    .navbar h2 {
        margin: 0;
        font-size: 24px;
        letter-spacing: 0.5px;
    }

    .nav-links {
        display: flex;
        align-items: center;
        gap: 12px;
    }

    .navbar a {
        padding: 11px 22px;
        text-decoration: none;
        border-radius: 7px;
        font-weight: bold;
        transition: 0.3s;
    }

    .cart-btn {
        background: white;
        color: #1857bd;
    }

    .logout-btn {
        background: #ffeded;
        color: #c62828;
    }

    .navbar a:hover {
        transform: translateY(-2px);
        opacity: 0.9;
    }

    .container {
        width: 92%;
        max-width: 1250px;
        margin: 35px auto;
    }

    .welcome {
        background: white;
        padding: 25px 30px;
        border-radius: 14px;
        box-shadow: 0 5px 20px rgba(0, 0, 0, 0.07);
        border-left: 5px solid #2874f0;
        margin-bottom: 28px;
    }

    .welcome h2 {
        margin: 0 0 8px;
        color: #1e3c72;
        font-size: 25px;
    }

    .welcome p {
        margin: 0;
        color: #777;
        font-size: 14px;
    }

    .section-heading {
        display: flex;
        justify-content: space-between;
        align-items: center;
        flex-wrap: wrap;
        gap: 10px;
        margin-bottom: 15px;
    }

    .section-heading h2 {
        margin: 0;
        color: #263b63;
        font-size: 22px;
    }

    .product-count {
        background: #e0ebff;
        color: #1857bd;
        padding: 8px 15px;
        border-radius: 20px;
        font-size: 13px;
        font-weight: bold;
    }

    .table-card {
        background: white;
        padding: 20px;
        border-radius: 14px;
        box-shadow: 0 5px 20px rgba(0, 0, 0, 0.07);
        overflow-x: auto;
    }

    table {
        width: 100%;
        min-width: 750px;
        border-collapse: collapse;
    }

    th, td {
        padding: 16px 13px;
        text-align: center;
        border-bottom: 1px solid #e8edf5;
    }

    th {
        background: #263b63;
        color: white;
        font-size: 14px;
        white-space: nowrap;
    }

    td {
        color: #444;
        font-size: 14px;
    }

    tbody tr {
        transition: 0.2s;
    }

    tbody tr:hover {
        background: #f0f5ff;
    }

    .price {
        color: #16753a;
        font-weight: bold;
        white-space: nowrap;
    }

    .quantity {
        font-weight: bold;
        color: #263b63;
    }

    input[type="number"] {
        width: 65px;
        padding: 9px;
        border: 1px solid #cbd5e1;
        border-radius: 7px;
        outline: none;
        text-align: center;
        font-size: 14px;
    }

    input[type="number"]:focus {
        border-color: #2874f0;
        box-shadow: 0 0 0 3px rgba(40, 116, 240, 0.12);
    }

    button {
        background: linear-gradient(135deg, #2874f0, #1857bd);
        color: white;
        border: none;
        padding: 10px 15px;
        border-radius: 7px;
        cursor: pointer;
        font-size: 13px;
        font-weight: bold;
        transition: 0.3s;
        margin-left: 5px;
    }

    button:hover {
        transform: translateY(-2px);
        box-shadow: 0 5px 12px rgba(40, 116, 240, 0.25);
    }

    .out-stock {
        display: inline-block;
        background: #ffe8e8;
        color: #c62828;
        padding: 8px 12px;
        border-radius: 6px;
        font-size: 12px;
        font-weight: bold;
    }

    .message {
        padding: 14px 18px;
        margin-bottom: 20px;
        border-radius: 9px;
        font-size: 14px;
        font-weight: bold;
        line-height: 1.5;
    }

    .warning {
        background: #fff5dc;
        color: #8a6200;
        border: 1px solid #f2d58b;
    }

    .empty {
        text-align: center;
        padding: 45px 20px;
        background: white;
        border-radius: 14px;
        box-shadow: 0 5px 20px rgba(0, 0, 0, 0.07);
        color: #777;
        font-size: 16px;
    }

    .empty h3 {
        color: #263b63;
        margin-top: 0;
    }

    .back {
        display: inline-block;
        margin-top: 25px;
        padding: 11px 20px;
        background: white;
        color: #2874f0;
        text-decoration: none;
        border: 1px solid #2874f0;
        border-radius: 7px;
        font-weight: bold;
        transition: 0.3s;
    }

    .back:hover {
        background: #2874f0;
        color: white;
    }

    @media (max-width: 600px) {
        .navbar {
            padding: 17px 5%;
        }

        .navbar h2 {
            font-size: 20px;
        }

        .nav-links {
            width: 100%;
        }

        .container {
            width: 94%;
            margin: 22px auto;
        }

        .welcome {
            padding: 20px;
        }

        .welcome h2 {
            font-size: 21px;
        }

        .table-card {
            padding: 12px;
        }
    }
</style>
</head>

<body>

<div class="navbar">

    <h2>LIPU ELECTRONICS</h2>

    <div class="nav-links">

        <a href="viewCart" class="cart-btn">
            View Cart
        </a>

        <a href="customerLogout" class="logout-btn">
            Logout
        </a>

    </div>

</div>

<div class="container">

    <div class="welcome">
        <h2>Welcome, <%= customer.getName() %></h2>
        <p>Explore our products and add your favourite items to your cart.</p>
    </div>

    <div class="section-heading">
        <h2>Available Products</h2>

        <span class="product-count">
            Total Products: <%= productList.size() %>
        </span>
    </div>

    <%
        if ("stock".equals(error)) {
    %>
        <div class="message warning">
            Requested quantity is not available in stock.
        </div>
    <%
        } else if ("invalid".equals(error)) {
    %>
        <div class="message warning">
            Please enter a valid quantity.
        </div>
    <%
        } else if ("notfound".equals(error)) {
    %>
        <div class="message warning">
            Product not found.
        </div>
    <%
        } else if ("failed".equals(error)) {
    %>
        <div class="message warning">
            Unable to add product to cart. Please try again.
        </div>
    <%
        }
    %>

    <% if (productList.isEmpty()) { %>

        <div class="empty">
            <h3>No Products Available</h3>
            <p>There are currently no products available. Please check again later.</p>
        </div>

    <% } else { %>

        <div class="table-card">

            <table>
                <thead>
                    <tr>
                        <th>Product Code</th>
                        <th>Product Name</th>
                        <th>Company</th>
                        <th>Price</th>
                        <th>Available Quantity</th>
                        <th>Action</th>
                    </tr>
                </thead>

                <tbody>

                    <% for (ProductBean pb : productList) { %>

                        <tr>
                            <td><%= pb.getPcode() %></td>

                            <td><strong><%= pb.getPname() %></strong></td>

                            <td><%= pb.getPcompany() %></td>

                            <td class="price">
                                Rs. <%= pb.getPprice() %>
                            </td>

                            <td class="quantity">
                                <%= pb.getPqty() %>
                            </td>

                            <td>

                                <% if (Integer.parseInt(pb.getPqty()) > 0) { %>

                                    <form action="addToCart" method="post">

                                        <input type="hidden"
                                               name="pcode"
                                               value="<%= pb.getPcode() %>">

                                        <input type="number"
                                               name="quantity"
                                               min="1"
                                               max="<%= pb.getPqty() %>"
                                               value="1"
                                               required>

                                        <button type="submit">
                                            Add to Cart
                                        </button>

                                    </form>

                                <% } else { %>

                                    <span class="out-stock">
                                        Out of Stock
                                    </span>

                                <% } %>

                            </td>
                        </tr>

                    <% } %>

                </tbody>
            </table>

        </div>

    <% } %>

    <a class="back" href="CustomerHome.jsp">
        Back to Customer Home
    </a>

</div>

</body>
</html>
