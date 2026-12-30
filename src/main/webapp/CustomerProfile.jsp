
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("customer") == null) {
        response.sendRedirect("CustomerLogin.html");
        return;
    }

    String[] customer = (String[]) request.getAttribute("customer");

    if (customer == null) {
        response.sendRedirect("customerProfile");
        return;
    }

    String success = request.getParameter("success");
    String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>LIPU ELECTRONICS - My Profile</title>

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

/* Header */
.header {
    background: linear-gradient(90deg, #172b4d, #294b7a);
    color: white;
    padding: 20px 5%;
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 12px;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
}

.header h2 {
    margin: 0;
    font-size: 23px;
}

.header a {
    color: white;
    text-decoration: none;
    font-weight: bold;
    font-size: 14px;
}

.header a:hover {
    color: #a9ccff;
}

/* Profile Card */
.container {
    max-width: 720px;
    width: 92%;
    margin: 40px auto;
    background: white;
    padding: 30px;
    border-radius: 15px;
    box-shadow: 0 8px 25px rgba(0, 0, 0, 0.09);
}

.profile-heading {
    text-align: center;
    margin-bottom: 25px;
}

.profile-heading h2 {
    color: #183b70;
    font-size: 27px;
    margin: 0 0 9px;
}

.profile-heading p {
    color: #778399;
    font-size: 14px;
    margin: 0;
}

/* Profile Initial */
.avatar {
    width: 75px;
    height: 75px;
    margin: 0 auto 15px;
    border-radius: 50%;
    background: linear-gradient(135deg, #2874f0, #183b70);
    color: white;
    display: flex;
    justify-content: center;
    align-items: center;
    font-size: 30px;
    font-weight: bold;
}

/* Messages */
.message {
    padding: 13px;
    border-radius: 7px;
    text-align: center;
    margin-bottom: 18px;
    font-size: 14px;
    font-weight: bold;
}

.success {
    color: #176b3a;
    background: #e6f7ed;
    border: 1px solid #b8e5c8;
}

.error {
    color: #b42332;
    background: #fff0f0;
    border: 1px solid #f2c2c7;
}

/* Details */
.detail {
    display: flex;
    align-items: flex-start;
    padding: 16px 14px;
    border-bottom: 1px solid #e8edf4;
    transition: 0.2s;
    border-radius: 6px;
    gap: 15px;
}

.detail:hover {
    background: #edf4ff;
    padding-left: 19px;
}

.detail strong {
    width: 145px;
    min-width: 145px;
    color: #263f6b;
    font-size: 14px;
}

.detail span {
    color: #526174;
    font-size: 14px;
    overflow-wrap: anywhere;
}

/* Buttons */
.buttons {
    display: flex;
    justify-content: center;
    gap: 12px;
    flex-wrap: wrap;
    margin-top: 28px;
}

.btn {
    display: inline-block;
    padding: 12px 22px;
    border-radius: 7px;
    color: white;
    text-decoration: none;
    font-size: 14px;
    font-weight: bold;
    transition: 0.2s;
}

.back-btn {
    background: #263f6b;
}

.back-btn:hover {
    background: #172d50;
    transform: translateY(-2px);
}

.edit-btn {
    background: #2874f0;
}

.edit-btn:hover {
    background: #1558c0;
    transform: translateY(-2px);
}

/* Footer */
.footer {
    text-align: center;
    padding: 20px;
    color: #8993a3;
    font-size: 12px;
}

@media (max-width: 550px) {
    .header {
        padding: 18px 5%;
    }

    .header h2 {
        font-size: 20px;
    }

    .container {
        padding: 20px 16px;
        margin: 25px auto;
    }

    .detail {
        flex-direction: column;
        gap: 7px;
    }

    .detail strong {
        width: auto;
    }

    .buttons {
        flex-direction: column;
    }

    .btn {
        text-align: center;
    }
}
</style>
</head>

<body>

<div class="header">
    <h2>LIPU ELECTRONICS</h2>
    <a href="CustomerHome.jsp">Back to Home</a>
</div>

<div class="container">

    <div class="profile-heading">

        <div class="avatar">
            <%= customer[1] != null && !customer[1].isEmpty()
                ? customer[1].substring(0, 1).toUpperCase() : "C" %>
        </div>

        <h2>My Profile</h2>
        <p>View your personal account information</p>

    </div>

    <% if ("1".equals(success)) { %>

        <div class="message success">
            Profile updated successfully!
        </div>

    <% } else if ("1".equals(error)) { %>

        <div class="message error">
            Unable to update profile. Please try again.
        </div>

    <% } else if ("invalid".equals(error)) { %>

        <div class="message error">
            Please enter valid details.
        </div>

    <% } %>

    <div class="detail">
        <strong>Customer ID</strong>
        <span><%= customer[0] %></span>
    </div>

    <div class="detail">
        <strong>Name</strong>
        <span><%= customer[1] %></span>
    </div>

    <div class="detail">
        <strong>Mobile</strong>
        <span><%= customer[2] %></span>
    </div>

    <div class="detail">
        <strong>Email</strong>
        <span><%= customer[3] %></span>
    </div>

    <div class="detail">
        <strong>Address</strong>
        <span><%= customer[4] == null ? "" : customer[4] %></span>
    </div>

    <div class="detail">
        <strong>Username</strong>
        <span><%= customer[5] %></span>
    </div>

    <div class="buttons">

        <a href="CustomerHome.jsp" class="btn back-btn">
            Back to Dashboard
        </a>

        <a href="EditCustomerProfile.jsp" class="btn edit-btn">
            Edit Profile
        </a>

    </div>

</div>

<div class="footer">
    &copy; 2026 LIPU ELECTRONICS. All Rights Reserved.
</div>

</body>
</html>
