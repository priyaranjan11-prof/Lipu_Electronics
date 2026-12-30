
<%@ page import="java.util.ArrayList" %>

<%
    String admin = (String) session.getAttribute("admin");

    if (admin == null) {
        response.sendRedirect("AdminLogin.html");
        return;
    }

    ArrayList<String[]> orderList =
        (ArrayList<String[]>) request.getAttribute("orderList");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Manage Orders | LIPU ELECTRONICS</title>

<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Segoe UI', Arial, sans-serif;
    background: #f1f5f9;
    color: #1e293b;
}

/* Header */

.header {
    background: linear-gradient(120deg, #101c3a, #174a78);
    color: white;
    padding: 25px 35px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
}

.header h1 {
    font-size: 25px;
    letter-spacing: 1px;
}

.header p {
    margin-top: 6px;
    color: #cbd5e1;
    font-size: 14px;
}

.header a {
    background: #ffffff;
    color: #174a78;
    text-decoration: none;
    padding: 11px 20px;
    border-radius: 7px;
    font-weight: bold;
    transition: 0.3s;
}

.header a:hover {
    background: #dbeafe;
}

/* Main container */

.main {
    width: 96%;
    max-width: 1500px;
    margin: 30px auto;
}

/* Summary card */

.summary {
    background: white;
    padding: 24px;
    border-radius: 12px;
    border-left: 5px solid #2563eb;
    box-shadow: 0 4px 15px rgba(0,0,0,0.06);
    margin-bottom: 25px;
}

.summary h3 {
    color: #64748b;
    font-size: 15px;
    margin-bottom: 10px;
}

.summary h2 {
    color: #174a78;
    font-size: 32px;
}

/* Messages */

.message, .error {
    padding: 13px;
    border-radius: 7px;
    margin-bottom: 18px;
    text-align: center;
    font-weight: bold;
}

.message {
    background: #dcfce7;
    color: #166534;
}

.error {
    background: #fee2e2;
    color: #991b1b;
}

/* Table section */

.table-card {
    background: white;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.06);
}

.table-heading {
    margin-bottom: 20px;
}

.table-heading h2 {
    font-size: 21px;
    color: #172554;
}

.table-heading p {
    color: #64748b;
    margin-top: 6px;
    font-size: 14px;
}

.table-wrapper {
    width: 100%;
    overflow-x: auto;
}

table {
    width: 100%;
    min-width: 1150px;
    border-collapse: collapse;
}

th {
    background: #172b4d;
    color: white;
    padding: 16px 12px;
    font-size: 13px;
    text-transform: uppercase;
    letter-spacing: 0.5px;
}

td {
    padding: 15px 12px;
    text-align: center;
    border-bottom: 1px solid #e2e8f0;
    font-size: 14px;
}

tbody tr {
    transition: 0.2s;
}

tbody tr:hover {
    background: #eff6ff;
}

.order-id {
    color: #2563eb;
    font-weight: bold;
}

.customer-id {
    font-weight: 600;
    color: #334155;
}

.amount {
    color: #15803d;
    font-weight: bold;
    white-space: nowrap;
}

.product-code {
    color: #475569;
    font-weight: 600;
}

/* Status badges */

.status {
    display: inline-block;
    padding: 7px 12px;
    border-radius: 20px;
    font-size: 11px;
    font-weight: bold;
    letter-spacing: 0.4px;
}

.pending {
    background: #fef3c7;
    color: #92400e;
}

.confirmed {
    background: #dbeafe;
    color: #1d4ed8;
}

.shipped {
    background: #ede9fe;
    color: #6d28d9;
}

.delivered {
    background: #dcfce7;
    color: #166534;
}

.cancelled {
    background: #fee2e2;
    color: #b91c1c;
}

/* Update form */

.update-form {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 7px;
}

select {
    padding: 9px;
    border: 1px solid #cbd5e1;
    border-radius: 6px;
    background: white;
    color: #334155;
    outline: none;
}

select:focus {
    border-color: #2563eb;
}

button {
    padding: 9px 13px;
    background: #2563eb;
    color: white;
    border: none;
    border-radius: 6px;
    cursor: pointer;
    font-weight: bold;
    transition: 0.3s;
}

button:hover {
    background: #1d4ed8;
}

.no-orders {
    padding: 35px;
    color: #64748b;
    font-size: 16px;
}

/* Footer */

.footer {
    text-align: center;
    padding: 22px;
    color: #64748b;
    font-size: 13px;
}

/* Responsive */

@media(max-width: 600px) {

    .header {
        padding: 20px;
    }

    .header h1 {
        font-size: 20px;
    }

    .main {
        width: 94%;
        margin: 20px auto;
    }

    .table-card {
        padding: 15px;
    }

    .summary h2 {
        font-size: 27px;
    }
}

</style>

</head>

<body>

<!-- Header -->

<div class="header">

    <div>
        <h1>LIPU ELECTRONICS</h1>
        <p>Admin Panel / Order Management</p>
    </div>

    <a href="AdminHome.jsp">Back to Dashboard</a>

</div>


<div class="main">

    <!-- Order Summary -->

    <div class="summary">

        <h3>Total Customer Orders</h3>

        <h2>
            <%= orderList == null ? 0 : orderList.size() %>
        </h2>

    </div>


    <!-- Table Card -->

    <div class="table-card">

        <div class="table-heading">

            <h2>Manage Customer Orders</h2>

            <p>View customer purchases and manage order status.</p>

        </div>


        <% if ("1".equals(request.getParameter("success"))) { %>

            <div class="message">
                Order status updated successfully!
            </div>

        <% } %>


        <% if ("1".equals(request.getParameter("error"))) { %>

            <div class="error">
                Unable to update order status!
            </div>

        <% } %>


        <div class="table-wrapper">

            <table>

                <thead>

                    <tr>
                        <th>Order ID</th>
                        <th>Customer ID</th>
                        <th>Order Date</th>
                        <th>Total Amount</th>
                        <th>Current Status</th>
                        <th>Total Items</th>
                        <th>Product Codes</th>
                        <th>Update Status</th>
                    </tr>

                </thead>

                <tbody>

                <%
                    if (orderList != null && !orderList.isEmpty()) {

                        for (String[] order : orderList) {

                            String statusClass = "pending";

                            if ("CONFIRMED".equals(order[4])) {
                                statusClass = "confirmed";
                            } else if ("SHIPPED".equals(order[4])) {
                                statusClass = "shipped";
                            } else if ("DELIVERED".equals(order[4])) {
                                statusClass = "delivered";
                            } else if ("CANCELLED".equals(order[4])) {
                                statusClass = "cancelled";
                            }
                %>

                    <tr>

                        <td class="order-id">
                            #<%= order[0] %>
                        </td>

                        <td class="customer-id">
                            <%= order[1] %>
                        </td>

                        <td>
                            <%= order[2] %>
                        </td>

                        <td class="amount">
                            Rs. <%= order[3] %>
                        </td>

                        <td>
                            <span class="status <%= statusClass %>">
                                <%= order[4] %>
                            </span>
                        </td>

                        <td>
                            <%= order[5] %>
                        </td>

                        <td class="product-code">
                            <%= order[6] %>
                        </td>

                        <td>

                            <form action="updateOrderStatus"
                                  method="post"
                                  class="update-form">

                                <input type="hidden"
                                       name="orderId"
                                       value="<%= order[0] %>">

                                <select name="status" required>

                                    <option value="PENDING"
                                        <%= "PENDING".equals(order[4]) ? "selected" : "" %>>
                                        Pending
                                    </option>

                                    <option value="CONFIRMED"
                                        <%= "CONFIRMED".equals(order[4]) ? "selected" : "" %>>
                                        Confirmed
                                    </option>

                                    <option value="SHIPPED"
                                        <%= "SHIPPED".equals(order[4]) ? "selected" : "" %>>
                                        Shipped
                                    </option>

                                    <option value="DELIVERED"
                                        <%= "DELIVERED".equals(order[4]) ? "selected" : "" %>>
                                        Delivered
                                    </option>

                                    <option value="CANCELLED"
                                        <%= "CANCELLED".equals(order[4]) ? "selected" : "" %>>
                                        Cancelled
                                    </option>

                                </select>

                                <button type="submit">
                                    Update
                                </button>

                            </form>

                        </td>

                    </tr>

                <%
                        }

                    } else {
                %>

                    <tr>
                        <td colspan="8" class="no-orders">
                            No customer orders found.
                        </td>
                    </tr>

                <% } %>

                </tbody>

            </table>

        </div>

    </div>

</div>


<div class="footer">
    LIPU ELECTRONICS | Admin Order Management
</div>

</body>
</html>
