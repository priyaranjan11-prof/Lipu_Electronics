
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
<title>Edit Customer Profile - N_Cart</title>

<style>
    body {
        margin: 0;
        font-family: Arial, sans-serif;
        background: #f1f3f6;
    }

    .container {
        width: 450px;
        margin: 40px auto;
        background: white;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 0 10px rgba(0,0,0,0.1);
    }

    h2 {
        text-align: center;
        color: #2874f0;
    }

    label {
        display: block;
        margin-top: 15px;
        font-weight: bold;
    }

    input, textarea {
        width: 100%;
        padding: 11px;
        margin-top: 7px;
        border: 1px solid #ccc;
        border-radius: 5px;
        box-sizing: border-box;
        font-size: 15px;
    }

    input[readonly] {
        background: #eee;
    }

    button {
        width: 100%;
        padding: 12px;
        margin-top: 22px;
        background: #2874f0;
        color: white;
        border: none;
        border-radius: 5px;
        font-size: 16px;
        cursor: pointer;
    }

    button:hover {
        background: #1857bd;
    }

    .back {
        display: block;
        text-align: center;
        margin-top: 18px;
        color: #2874f0;
        text-decoration: none;
    }
</style>
</head>

<body>

<div class="container">

    <h2>Edit My Profile</h2>

    <form action="editCustomerProfile" method="post">

        <label>Customer ID</label>
        <input type="text"
               value="<%= customer.getCustomerId() %>"
               readonly>

        <label>Username</label>
        <input type="text"
               value="<%= customer.getUsername() %>"
               readonly>

        <label>Name</label>
        <input type="text"
               name="name"
               value="<%= customer.getName() %>"
               required>

        <label>Mobile Number</label>
        <input type="text"
               name="mobile"
               value="<%= customer.getMobile() %>"
               pattern="[0-9]{10}"
               maxlength="10"
               required>

        <label>Email</label>
        <input type="email"
               name="email"
               value="<%= customer.getEmail() %>"
               required>

        <label>Address</label>
        <textarea name="address"
                  rows="4"
                  required><%= customer.getAddress() %></textarea>

        <button type="submit">Update Profile</button>

    </form>

    <a href="customerProfile" class="back">
        Back to My Profile
    </a>

</div>

</body>
</html>
