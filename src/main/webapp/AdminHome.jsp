
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    String username = (String) session.getAttribute("admin");

    if (username == null) {
        response.sendRedirect("AdminLogin.html");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>LIPU ELECTRONICS - Admin Dashboard</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: linear-gradient(135deg, #eef2f7, #dce6f1);
    min-height: 100vh;
}

/* Navbar */
.navbar {
    background: linear-gradient(90deg, #123c69, #2874f0);
    color: white;
    padding: 22px 45px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    box-shadow: 0 3px 12px rgba(0,0,0,0.2);
}

.navbar h2 {
    font-size: 27px;
    letter-spacing: 1px;
}

.logout {
    background: white;
    color: #2874f0;
    padding: 11px 23px;
    text-decoration: none;
    border-radius: 6px;
    font-weight: bold;
    transition: 0.3s;
}

.logout:hover {
    background: #ff4d4d;
    color: white;
    transform: scale(1.05);
}

/* Main Container */
.container {
    max-width: 1250px;
    margin: auto;
    padding: 45px 30px;
}

/* Welcome Section */
.welcome {
    margin-bottom: 38px;
}

.welcome h2 {
    font-size: 29px;
    color: #17365d;
    margin-bottom: 12px;
}

.welcome p {
    color: #536579;
    font-size: 17px;
}

/* Cards Layout */
.cards {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 28px;
}

/* Individual Card */
.card {
    background: white;
    min-height: 225px;
    padding: 32px 25px;
    border-radius: 12px;
    text-align: center;
    box-shadow: 0 4px 14px rgba(0,0,0,0.09);
    border-bottom: 4px solid #2874f0;

    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;

    transition: transform 0.3s ease,
                box-shadow 0.3s ease,
                border-color 0.3s ease;
}

/* Card Hover Effect */
.card:hover {
    transform: translateY(-10px);
    box-shadow: 0 12px 25px rgba(0,0,0,0.18);
    border-bottom-color: #ff8c00;
}

.card h3 {
    color: #174a8b;
    font-size: 22px;
    margin-bottom: 16px;
    transition: color 0.3s;
}

.card:hover h3 {
    color: #e67e22;
}

.card p {
    color: #586575;
    font-size: 15px;
    line-height: 1.6;
    margin-bottom: 22px;
}

/* Card Buttons */
.card a {
    display: inline-block;
    background: #2874f0;
    color: white;
    padding: 11px 23px;
    text-decoration: none;
    border-radius: 6px;
    font-size: 15px;
    font-weight: bold;
    transition: background 0.3s, transform 0.3s;
}

.card a:hover {
    background: #1558c0;
    transform: scale(1.06);
}

/* Responsive Design */
@media (max-width: 900px) {
    .cards {
        grid-template-columns: repeat(2, 1fr);
    }
}

@media (max-width: 600px) {
    .navbar {
        padding: 18px;
        flex-direction: column;
        gap: 18px;
        text-align: center;
    }

    .navbar h2 {
        font-size: 22px;
    }

    .container {
        padding: 30px 18px;
    }

    .cards {
        grid-template-columns: 1fr;
    }

    .card {
        min-height: 210px;
    }
}
</style>

</head>

<body>

    <!-- Navbar -->
    <div class="navbar">

        <h2>LIPU ELECTRONICS - Admin Panel</h2>

        <a href="adminLogout" class="logout">Logout</a>

    </div>

    <!-- Main Container -->
    <div class="container">

        <div class="welcome">
            <h2>Welcome, <%= username %>!</h2>
            <p>Manage your online electronics shopping store.</p>
        </div>

        <div class="cards">

            <!-- Add Product -->
            <div class="card">
                <h3>Add Product</h3>
                <p>Add new electronic products to your store.</p>
                <a href="AddProduct.html">Add Product</a>
            </div>

            <!-- View Products -->
            <div class="card">
                <h3>View Products</h3>
                <p>View all available products in your store.</p>
                <a href="viewProducts">View Products</a>
            </div>

            <!-- Manage Products -->
            <div class="card">
                <h3>Manage Products</h3>
                <p>Edit or delete existing products.</p>
                <a href="viewProducts">Manage Products</a>
            </div>

            <!-- Manage Customers -->
            <div class="card">
                <h3>Manage Customers</h3>
                <p>View and manage registered customer details.</p>
                <a href="adminCustomers">Manage Customers</a>
            </div>

            <!-- Manage Orders -->
            <div class="card">
                <h3>Manage Orders</h3>
                <p>View customer orders and update order status.</p>
                <a href="adminOrders">Manage Orders</a>
            </div>

        </div>

    </div>

</body>
</html>
