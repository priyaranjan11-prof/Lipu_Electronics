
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

    ArrayList<String[]> orderList =
        (ArrayList<String[]>) request.getAttribute("orderList");

    if (orderList == null) {
        orderList = new ArrayList<String[]>();
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>LIPU ELECTRONICS - My Order History</title>

<style>
* {
    box-sizing: border-box;
}

body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: linear-gradient(135deg, #eaf1ff, #f5f7fb);
    color: #263238;
}

.header {
    background: linear-gradient(90deg, #172b4d, #294b7a);
    color: white;
    padding: 20px 5%;
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
}

.header h2 {
    margin: 0;
    font-size: 23px;
    letter-spacing: 0.5px;
}

.nav-links {
    display: flex;
    flex-wrap: wrap;
    gap: 22px;
}

.header a {
    color: white;
    text-decoration: none;
    font-size: 14px;
    font-weight: bold;
}

.header a:hover {
    color: #a9ccff;
}

.container {
    width: 92%;
    max-width: 1150px;
    margin: 35px auto;
    background: white;
    padding: 30px;
    border-radius: 14px;
    box-shadow: 0 8px 25px rgba(0, 0, 0, 0.09);
}

.page-heading {
    margin-bottom: 22px;
}

.page-heading h2 {
    color: #183b70;
    margin: 0 0 10px;
    font-size: 25px;
}

.page-heading p {
    color: #68778b;
    font-size: 14px;
    margin: 0;
}

.summary {
    display: flex;
    align-items: center;
    justify-content: space-between;
    background: #edf4ff;
    border-left: 5px solid #2874f0;
    padding: 16px 20px;
    border-radius: 8px;
    margin-bottom: 25px;
    flex-wrap: wrap;
    gap: 10px;
}

.summary strong {
    color: #2455a4;
}

.order-count {
    background: #dceaff;
    color: #2455a4;
    padding: 8px 14px;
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
    min-width: 850px;
    border-collapse: collapse;
}

th {
    background: #263f6b;
    color: white;
    padding: 16px 12px;
    text-align: center;
    font-size: 14px;
}

td {
    padding: 15px 12px;
    text-align: center;
    border-bottom: 1px solid #e8edf4;
    color: #46546a;
    font-size: 13px;
}

tbody tr:nth-child(even) {
    background: #f7f9fc;
}

tbody tr:hover {
    background: #eaf2ff;
}

.order-link {
    color: #2563c7;
    text-decoration: none;
    font-weight: bold;
}

.order-link:hover {
    color: #174a9b;
    text-decoration: underline;
}

.amount {
    color: #16804a;
    font-weight: bold;
}

.status {
    display: inline-block;
    padding: 7px 12px;
    border-radius: 20px;
    font-size: 11px;
    font-weight: bold;
    white-space: nowrap;
}

.pending {
    background: #fff3cd;
    color: #946200;
}

.confirmed {
    background: #dceaff;
    color: #2455a4;
}

.shipped {
    background: #eee3ff;
    color: #6936a5;
}

.delivered {
    background: #d9f5e4;
    color: #16723e;
}

.cancelled {
    background: #ffe0e0;
    color: #b42332;
}

.cancel-btn {
    background: #dc3545;
    color: white;
    border: none;
    padding: 9px 13px;
    border-radius: 5px;
    cursor: pointer;
    font-size: 12px;
    font-weight: bold;
}

.cancel-btn:hover {
    background: #b02a37;
}

.not-allowed {
    color: #8993a3;
    font-size: 12px;
}

.message {
    padding: 12px;
    border-radius: 6px;
    text-align: center;
    margin-bottom: 20px;
    font-weight: bold;
}

.success-message {
    background: #d9f5e4;
    color: #16723e;
}

.error-message {
    background: #ffe0e0;
    color: #b42332;
}

.empty {
    text-align: center;
    padding: 45px 20px;
    background: #f7f9fc;
    border-radius: 10px;
    margin-top: 20px;
}

.empty h3 {
    color: #263f6b;
    margin-bottom: 10px;
}

.empty p {
    color: #778399;
    font-size: 14px;
}

.btn {
    display: inline-block;
    padding: 11px 20px;
    background: #263f6b;
    color: white;
    text-decoration: none;
    border-radius: 7px;
    margin-top: 22px;
    font-size: 14px;
}

.btn:hover {
    background: #174a9b;
}

.shopping-btn {
    background: #2874f0;
    margin-top: 12px;
}

.footer {
    text-align: center;
    padding: 20px;
    color: #8993a3;
    font-size: 12px;
}

@media (max-width: 650px) {
    .header {
        padding: 18px 5%;
    }

    .header h2 {
        font-size: 20px;
    }

    .nav-links {
        gap: 15px;
    }

    .container {
        width: 95%;
        padding: 18px;
        margin: 20px auto;
    }

    .page-heading h2 {
        font-size: 21px;
    }
}
</style>

<script>
function confirmCancellation() {
    return confirm(
        "Are you sure you want to cancel this order?"
    );
}
</script>

</head>

<body>

<div class="header">

    <h2>LIPU ELECTRONICS</h2>

    <div class="nav-links">
        <a href="CustomerHome.jsp">Home</a>
        <a href="viewCustomerProducts">Products</a>
        <a href="customerLogout">Logout</a>
    </div>

</div>

<div class="container">

    <div class="page-heading">

        <h2>My Order History</h2>

        <p>
            Welcome, <strong><%= customer.getName() %></strong>!
            View and track all your previous orders here.
        </p>

    </div>

    <% if ("1".equals(request.getParameter("cancelled"))) { %>

        <div class="message success-message">
            Your order has been cancelled successfully.
            Product stock has been restored.
        </div>

    <% } %>

    <% if ("1".equals(request.getParameter("error"))) { %>

        <div class="message error-message">
            Unable to cancel this order.
            It may already be cancelled or cannot be cancelled now.
        </div>

    <% } %>

    <% if ("invalid".equals(request.getParameter("error"))) { %>

        <div class="message error-message">
            Invalid order details.
        </div>

    <% } %>

    <div class="summary">

        <strong>Your Shopping History</strong>

        <span class="order-count">
            Total Orders: <%= orderList.size() %>
        </span>

    </div>

    <% if (orderList.isEmpty()) { %>

        <div class="empty">

            <h3>No Orders Yet</h3>

            <p>
                You have not placed any orders yet.
                Start shopping today!
            </p>

            <a href="viewCustomerProducts"
               class="btn shopping-btn">
                Start Shopping
            </a>

        </div>

    <% } else { %>

        <div class="table-wrapper">

            <table>

                <thead>
                    <tr>
                        <th>Order ID</th>
                        <th>Order Date</th>
                        <th>Total Amount</th>
                        <th>Order Status</th>
                        <th>Total Items</th>
                        <th>Action</th>
                    </tr>
                </thead>

                <tbody>

                <% for (String[] order : orderList) {

                    String status =
                        order[3] == null ? "" : order[3];

                    String statusClass =
                        status.toLowerCase();

                %>

                    <tr>

                        <td>
                            <a class="order-link"
                               href="orderDetails?orderId=<%= order[0] %>">
                                <%= order[0] %>
                            </a>
                        </td>

                        <td><%= order[1] %></td>

                        <td class="amount">
                            Rs. <%= order[2] %>
                        </td>

                        <td>
                            <span class="status <%= statusClass %>">
                                <%= status %>
                            </span>
                        </td>

                        <td><%= order[4] %></td>

                        <td>

                            <% if ("PENDING".equals(status) ||
                                   "CONFIRMED".equals(status)) { %>

                                <form action="cancelOrder"
                                      method="post"
                                      onsubmit="return confirmCancellation();">

                                    <input type="hidden"
                                           name="orderId"
                                           value="<%= order[0] %>">

                                    <button type="submit"
                                            class="cancel-btn">
                                        Cancel Order
                                    </button>

                                </form>

                            <% } else { %>

                                <span class="not-allowed">
                                    Not Available
                                </span>

                            <% } %>

                        </td>

                    </tr>

                <% } %>

                </tbody>

            </table>

        </div>

    <% } %>

    <a href="CustomerHome.jsp" class="btn">
        Back to Home
    </a>

</div>

<div class="footer">
    &copy; 2026 LIPU ELECTRONICS. All Rights Reserved.
</div>

</body>
</html>
