<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>MediCart | Admin Dashboard</title>

<style>
body {
    margin: 0;
    font-family: 'Segoe UI', Arial, sans-serif;
    background: #f4f7fb;
}

/* Sidebar */
.sidebar {
    width: 230px;
    height: 100vh;
    background: #1976d2;
    position: fixed;
    color: white;
    padding-top: 20px;
}

.sidebar h2 {
    text-align: center;
    margin-bottom: 30px;
}

.sidebar a {
    display: block;
    padding: 14px 20px;
    color: white;
    text-decoration: none;
    font-size: 15px;
}

.sidebar a:hover {
    background: #0d47a1;
}

/* Main content */
.main {
    margin-left: 230px;
    padding: 25px;
}

/* Top bar */
.topbar {
    background: white;
    padding: 15px 20px;
    border-radius: 10px;
    box-shadow: 0 5px 15px rgba(0,0,0,0.1);
    margin-bottom: 25px;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

/* Cards */
.cards {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
    gap: 20px;
}

.card {
    background: white;
    padding: 20px;
    border-radius: 12px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.1);
}

.card h3 {
    margin: 0;
    font-size: 16px;
    color: #555;
}

.card p {
    font-size: 28px;
    margin-top: 10px;
    color: #1976d2;
}

/* Table */
.table-box {
    background: white;
    margin-top: 30px;
    padding: 20px;
    border-radius: 12px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.1);
}

table {
    width: 100%;
    border-collapse: collapse;
}

table th, table td {
    padding: 12px;
    border-bottom: 1px solid #ddd;
    text-align: left;
}

table th {
    background: #e3f2fd;
}

/* Logout */
.logout {
    background: #d32f2f;
    color: white;
    padding: 8px 15px;
    border-radius: 6px;
    text-decoration: none;
}
</style>

</head>

<body>

<!-- Sidebar -->
<div class="sidebar">
    <h2>💊 MediCart</h2>
    <a href="#">🏠 Dashboard</a>
    <a href="/addMedicine">➕ Add Medicine</a>
	<a href="viewMedicines">📋 View Medicines</a>
    <a href="viewOrders">📦 Orders</a>
    <a href="#">👥 Customers</a>
    <a href="#">⚙ Settings</a>
</div>

<!-- Main Content -->
<div class="main">

    <!-- Top Bar -->
    <div class="topbar">
        <h3>Welcome, ${name} 👋</h3>
        <a href="/" class="logout">Logout</a>
    </div>

    <!-- Cards -->
    <div class="cards">
        <div class="card">
            <h3>Total Medicines</h3>
            <p>128</p>
        </div>

        <div class="card">
            <h3>Total Orders</h3>
            <p>76</p>
        </div>

        <div class="card">
            <h3>Customers</h3>
            <p>54</p>
        </div>

        <div class="card">
            <h3>Revenue</h3>
            <p>₹45,200</p>
        </div>
    </div>

    <!-- Recent Orders Table -->
    <div class="table-box">
        <h3>Recent Orders</h3>
        <table>
            <tr>
                <th>Order ID</th>
                <th>Customer</th>
                <th>Medicine</th>
                <th>Status</th>
            </tr>
            <tr>
                <td>#1001</td>
                <td>Rahul</td>
                <td>Paracetamol</td>
                <td>Delivered</td>
            </tr>
            <tr>
                <td>#1002</td>
                <td>Priya</td>
                <td>Vitamin C</td>
                <td>Pending</td>
            </tr>
        </table>
    </div>

</div>

</body>
</html>
