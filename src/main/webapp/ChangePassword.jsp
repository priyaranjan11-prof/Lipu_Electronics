

<%@ page import="com.bean.CustomerBean" %>

<%
    CustomerBean customer =
        (CustomerBean) session.getAttribute("customer");

    if (customer == null) {
        response.sendRedirect("CustomerLogin.html");
        return;
    }

    String success = request.getParameter("success");
    String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Change Password - LIPU ELECTRONICS</title>

<style>
    * {
        box-sizing: border-box;
    }

    body {
        margin: 0;
        min-height: 100vh;
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #1e3c72, #2a5298, #4776c7);
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 25px;
    }

    .container {
        width: 100%;
        max-width: 450px;
        padding: 38px;
        background: white;
        border-radius: 18px;
        box-shadow: 0 15px 40px rgba(0, 0, 0, 0.25);
    }

    .icon {
        width: 75px;
        height: 75px;
        margin: 0 auto 18px;
        border-radius: 50%;
        background: #e8f0ff;
        display: flex;
        justify-content: center;
        align-items: center;
        color: #2874f0;
        font-size: 35px;
        font-weight: bold;
    }

    h2 {
        text-align: center;
        color: #1e3c72;
        margin: 0 0 10px;
        font-size: 27px;
    }

    .subtitle {
        text-align: center;
        color: #777;
        font-size: 14px;
        margin-bottom: 28px;
        line-height: 1.5;
    }

    label {
        display: block;
        margin-top: 19px;
        margin-bottom: 8px;
        color: #333;
        font-weight: bold;
        font-size: 14px;
    }

    input {
        width: 100%;
        padding: 13px 14px;
        border: 1px solid #d5dce8;
        border-radius: 8px;
        font-size: 15px;
        outline: none;
        transition: 0.3s;
    }

    input:focus {
        border-color: #2874f0;
        box-shadow: 0 0 0 3px rgba(40, 116, 240, 0.12);
    }

    button {
        width: 100%;
        padding: 14px;
        margin-top: 28px;
        background: linear-gradient(135deg, #2874f0, #1857bd);
        color: white;
        border: none;
        border-radius: 8px;
        font-size: 16px;
        font-weight: bold;
        cursor: pointer;
        transition: 0.3s;
    }

    button:hover {
        transform: translateY(-2px);
        box-shadow: 0 7px 18px rgba(40, 116, 240, 0.3);
    }

    .message {
        padding: 12px;
        margin: 18px 0;
        border-radius: 8px;
        text-align: center;
        font-size: 14px;
        font-weight: bold;
        line-height: 1.5;
    }

    .success {
        color: #16753a;
        background: #e8f8ee;
        border: 1px solid #b7e7c7;
    }

    .error {
        color: #c62828;
        background: #fff0f0;
        border: 1px solid #f3c1c1;
    }

    .back {
        display: block;
        text-align: center;
        margin-top: 24px;
        color: #2874f0;
        text-decoration: none;
        font-weight: bold;
        font-size: 14px;
    }

    .back:hover {
        color: #1857bd;
        text-decoration: underline;
    }

    .footer {
        text-align: center;
        color: #999;
        font-size: 12px;
        margin-top: 25px;
    }

    @media (max-width: 480px) {
        .container {
            padding: 28px 22px;
        }

        h2 {
            font-size: 23px;
        }
    }
</style>
</head>

<body>

<div class="container">

    <div class="icon">&#128274;</div>

    <h2>Change Password</h2>

    <p class="subtitle">
        Update your password to keep your account secure.
    </p>

    <% if ("1".equals(success)) { %>
        <p class="message success">
            Password changed successfully!
        </p>
    <% } else if ("invalid".equals(error)) { %>
        <p class="message error">
            Please enter valid details. New password must have at least
            8 characters and both passwords must match.
        </p>
    <% } else if ("1".equals(error)) { %>
        <p class="message error">
            Current password is incorrect or password update failed.
        </p>
    <% } %>

    <form action="changePassword" method="post">

        <label>Current Password</label>
        <input type="password"
               name="currentPassword"
               placeholder="Enter current password"
               required>

        <label>New Password</label>
        <input type="password"
               name="newPassword"
               placeholder="Enter new password"
               minlength="8"
               required>

        <label>Confirm New Password</label>
        <input type="password"
               name="confirmPassword"
               placeholder="Confirm new password"
               minlength="8"
               required>

        <button type="submit">
            Update Password
        </button>

    </form>

    <a href="CustomerHome.jsp" class="back">
        &#8592; Back to Customer Home
    </a>

    <div class="footer">
        LIPU ELECTRONICS | Secure Customer Account
    </div>

</div>

</body>
</html>

