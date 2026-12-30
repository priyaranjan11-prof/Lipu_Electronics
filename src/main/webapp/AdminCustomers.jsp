
<%@ page import="java.util.ArrayList" %>

<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("AdminLogin.html");
        return;
    }

    ArrayList<String[]> customerList =
        (ArrayList<String[]>) request.getAttribute("customerList");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>LIPU ELECTRONICS - Manage Customers</title>

<style>
* {
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    margin: 0;
    padding: 30px 20px;
    background: linear-gradient(135deg, #eaf1ff, #f5f7fb);
    color: #263238;
}

.header {
    text-align: center;
    margin-bottom: 25px;
}

.header h1 {
    color: #183b70;
    margin-bottom: 8px;
    font-size: 30px;
}

.header p {
    color: #68778b;
    margin: 0;
    font-size: 14px;
}

.container {
    max-width: 1200px;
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
    margin-bottom: 20px;
    flex-wrap: wrap;
    gap: 10px;
}

.table-heading h2 {
    color: #263a5b;
    margin: 0;
    font-size: 21px;
}

.customer-count {
    background: #e8f0ff;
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
    padding: 15px 12px;
    text-align: left;
    font-size: 14px;
    white-space: nowrap;
}

td {
    padding: 14px 12px;
    border-bottom: 1px solid #e8edf4;
    font-size: 13px;
    color: #46546a;
}

tbody tr {
    transition: background 0.2s, transform 0.2s;
}

tbody tr:nth-child(even) {
    background: #f7f9fc;
}

tbody tr:hover {
    background: #eaf2ff;
}

.id {
    font-weight: bold;
    color: #2455a4;
}

.action-buttons {
    display: flex;
    align-items: center;
    gap: 8px;
    white-space: nowrap;
}

.view-btn,
.delete-btn {
    display: inline-block;
    border: none;
    padding: 9px 12px;
    border-radius: 6px;
    color: white;
    text-decoration: none;
    font-size: 12px;
    cursor: pointer;
    transition: 0.2s;
}

.view-btn {
    background: #2563c7;
}

.view-btn:hover {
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

.delete-form {
    display: inline;
    margin: 0;
}

.empty {
    text-align: center;
    padding: 35px;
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
    <p>Admin Panel | Customer Management</p>
</div>

<div class="container">

    <div class="table-heading">
        <h2>Manage Customers</h2>
        <span class="customer-count">
            Total Customers: <%= customerList == null ? 0 : customerList.size() %>
        </span>
    </div>

    <div class="table-wrapper">
        <table>
            <thead>
                <tr>
                    <th>Customer ID</th>
                    <th>Name</th>
                    <th>Mobile</th>
                    <th>Email</th>
                    <th>Username</th>
                    <th>Address</th>
                    <th>Action</th>
                </tr>
            </thead>

            <tbody>
            <%
                if (customerList != null && !customerList.isEmpty()) {
                    for (String[] customer : customerList) {
            %>
                <tr>
                    <td class="id"><%= customer[0] %></td>
                    <td><%= customer[1] %></td>
                    <td><%= customer[2] %></td>
                    <td><%= customer[3] %></td>
                    <td><%= customer[4] %></td>
                    <td><%= customer[5] == null ? "" : customer[5] %></td>

                    <td>
                        <div class="action-buttons">

                            <a class="view-btn"
                               href="viewCustomerDetails?customerId=<%= customer[0] %>">
                                View Details
                            </a>

                            <form class="delete-form"
                                  action="deleteCustomer"
                                  method="post"
                                  onsubmit="return confirm('Are you sure you want to delete this customer?');">

                                <input type="hidden"
                                       name="customerId"
                                       value="<%= customer[0] %>">

                                <button class="delete-btn" type="submit">
                                    Delete
                                </button>
                            </form>

                        </div>
                    </td>
                </tr>
            <%
                    }
                } else {
            %>
                <tr>
                    <td colspan="7" class="empty">
                        No customers found.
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
