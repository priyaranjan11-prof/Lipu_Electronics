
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
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>LIPU ELECTRONICS - Customer Dashboard</title>

<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    background: #f1f5fb;
    color: #26384a;
    min-height: 100vh;
}

/* Navigation Bar */

.navbar {
    background: linear-gradient(90deg, #0755bd, #0877c9, #00a6d6);
    color: white;
    padding: 20px 5%;
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
    box-shadow: 0 4px 15px rgba(0, 70, 150, 0.20);
}

.navbar h2 {
    font-size: 26px;
    letter-spacing: 1px;
}

.navbar p {
    font-size: 13px;
    margin-top: 5px;
    color: #e5f4ff;
}

.logout {
    background: white;
    color: #0755bd;
    padding: 11px 22px;
    border-radius: 7px;
    text-decoration: none;
    font-weight: bold;
    transition: 0.3s;
}

.logout:hover {
    background: #e3f1ff;
    transform: translateY(-3px);
    box-shadow: 0 5px 12px rgba(0, 0, 0, 0.15);
}

/* Main Container */

.container {
    width: 90%;
    max-width: 1200px;
    margin: 35px auto;
}

/* Welcome Section */

.welcome {
    background: white;
    padding: 30px;
    border-radius: 14px;
    margin-bottom: 30px;
    box-shadow: 0 5px 18px rgba(0, 0, 0, 0.07);
    border-left: 6px solid #0877c9;
}

.welcome h1 {
    color: #0755bd;
    font-size: 27px;
    margin-bottom: 12px;
}

.welcome p {
    color: #64748b;
    font-size: 15px;
    line-height: 1.7;
}

/* Section Heading */

.section-title {
    color: #173b70;
    font-size: 23px;
    margin-bottom: 20px;
}

/* Dashboard Cards */

.dashboard {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 22px;
    margin-bottom: 35px;
}

.card {
    background: white;
    min-height: 190px;
    padding: 25px 18px;
    border-radius: 13px;
    text-align: center;
    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.07);
    transition: 0.3s ease;
    border-bottom: 4px solid transparent;
}

.card:hover {
    transform: translateY(-8px);
    box-shadow: 0 12px 25px rgba(0, 70, 150, 0.15);
    border-bottom-color: #0877c9;
}

.card h3 {
    color: #173b70;
    font-size: 19px;
    margin-bottom: 12px;
}

.card p {
    color: #64748b;
    font-size: 14px;
    line-height: 1.6;
    margin-bottom: 18px;
}

/* Dashboard Buttons */

.btn {
    display: inline-block;
    padding: 11px 19px;
    color: white;
    text-decoration: none;
    border-radius: 7px;
    font-size: 14px;
    font-weight: bold;
    transition: 0.3s ease;
}

.btn:hover {
    transform: scale(1.05);
    box-shadow: 0 5px 12px rgba(0, 0, 0, 0.18);
}

.products-btn {
    background: #0877c9;
}

.orders-btn {
    background: #16803c;
}

.profile-btn {
    background: #7952b3;
}

.password-btn {
    background: #e67e22;
}

/* Customer Details */

.details-container {
    background: white;
    padding: 30px;
    border-radius: 14px;
    box-shadow: 0 5px 18px rgba(0, 0, 0, 0.07);
}

.details-container h2 {
    color: #0755bd;
    font-size: 22px;
    margin-bottom: 22px;
    padding-bottom: 14px;
    border-bottom: 2px solid #e5edf7;
}

.details {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 18px;
}

.detail-item {
    background: #f5f9ff;
    padding: 17px;
    border-radius: 8px;
    border: 1px solid #e0eaf8;
    transition: 0.3s;
}

.detail-item:hover {
    background: #eaf3ff;
    border-color: #9ac7f5;
}

.detail-item b {
    display: block;
    color: #0755bd;
    font-size: 14px;
    margin-bottom: 8px;
}

.detail-item span {
    color: #34465c;
    font-size: 15px;
    overflow-wrap: anywhere;
}

/* Footer */

.footer {
    text-align: center;
    padding: 25px 10px;
    color: #8290a0;
    font-size: 13px;
}

/* Responsive Design */

@media (max-width: 950px) {
    .dashboard {
        grid-template-columns: repeat(2, 1fr);
    }
}

@media (max-width: 600px) {
    .navbar {
        padding: 18px 20px;
    }

    .navbar h2 {
        font-size: 21px;
    }

    .container {
        width: 92%;
        margin: 22px auto;
    }

    .welcome {
        padding: 22px;
    }

    .welcome h1 {
        font-size: 22px;
    }

    .dashboard {
        grid-template-columns: 1fr;
    }

    .details {
        grid-template-columns: 1fr;
    }

    .details-container {
        padding: 22px;
    }
}

</style>

</head>

<body>

<!-- Navigation Bar -->

<div class="navbar">

    <div>
        <h2>LIPU ELECTRONICS</h2>
        <p>Customer Shopping Dashboard</p>
    </div>

    <a class="logout" href="customerLogout">
        Logout
    </a>

</div>


<div class="container">

    <!-- Welcome Section -->

    <div class="welcome">

        <h1>Welcome, <%= customer.getName() %>!</h1>

        <p>
            Welcome to LIPU ELECTRONICS.
            Explore our latest electronic products,
            manage your orders and update your account details.
        </p>

    </div>


    <!-- Shopping Dashboard -->

    <h2 class="section-title">My Dashboard</h2>

    <div class="dashboard">

        <div class="card">

            <h3>Shop Products</h3>

            <p>
                Explore our electronics collection
                and find your favourite products.
            </p>

            <a href="viewCustomerProducts"
               class="btn products-btn">
                View Products
            </a>

        </div>


        <div class="card">

            <h3>My Orders</h3>

            <p>
                Check your previous purchases
                and track your order status.
            </p>

            <a href="customerOrderHistory"
               class="btn orders-btn">
                View Orders
            </a>

        </div>


        <div class="card">

            <h3>My Profile</h3>

            <p>
                View and update your personal
                account information.
            </p>

            <a href="customerProfile"
               class="btn profile-btn">
                View Profile
            </a>

        </div>


        <div class="card">

            <h3>Change Password</h3>

            <p>
                Keep your account secure
                by updating your password.
            </p>

            <a href="ChangePassword.jsp"
               class="btn password-btn">
                Change Password
            </a>

        </div>

    </div>


    <!-- Customer Details -->

    <div class="details-container">

        <h2>Customer Information</h2>

        <div class="details">

            <div class="detail-item">
                <b>Customer ID</b>
                <span><%= customer.getCustomerId() %></span>
            </div>

            <div class="detail-item">
                <b>Username</b>
                <span><%= customer.getUsername() %></span>
            </div>

            <div class="detail-item">
                <b>Full Name</b>
                <span><%= customer.getName() %></span>
            </div>

            <div class="detail-item">
                <b>Mobile Number</b>
                <span><%= customer.getMobile() %></span>
            </div>

            <div class="detail-item">
                <b>Email Address</b>
                <span><%= customer.getEmail() %></span>
            </div>

            <div class="detail-item">
                <b>Address</b>
                <span><%= customer.getAddress() %></span>
            </div>

        </div>

    </div>

</div>


<!-- Footer -->

<div class="footer">

    © 2026 LIPU ELECTRONICS. All Rights Reserved.

</div>

</body>
</html>
