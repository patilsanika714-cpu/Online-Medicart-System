<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.util.*, com.example.demo.model.Order"%>

<!DOCTYPE html>
<html>
<head>
<title>Admin | Orders</title>

<style>
body {
    font-family: Arial;
    background: #f4f7fb;
    padding: 20px;
}

.container {
    background: white;
    padding: 20px;
    border-radius: 12px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.15);
}

h2 {
    text-align: center;
    color: #1976d2;
}

/* Back button */
.back {
    margin-bottom: 15px;
}

.back a {
    text-decoration: none;
    padding: 8px 16px;
    border-radius: 8px;
    border: 2px solid #1976d2;
    color: #1976d2;
    font-weight: bold;
    transition: 0.3s;
}

.back a:hover {
    background: #1976d2;
    color: white;
}

table {
    width: 100%;
    border-collapse: collapse;
}

th, td {
    padding: 10px;
    border-bottom: 1px solid #ddd;
    text-align: center;
}

th {
    background: #1976d2;
    color: white;
}

tr:hover {
    background: #f1f5ff;
}
</style>
</head>

<body>

<div class="container">

    <!-- Back Button -->
    <div class="back">
        <a href="Admindashboard">← Back to Dashboard</a>
    </div>

    <h2>📦 All Orders</h2>

    <table>
        <tr>
            <th>ID</th>
            <th>Medicine</th>
            <th>Qty</th>
            <th>Total ₹</th>
            <th>Customer</th>
            <th>Mobile</th>
            <th>Email</th>
            <th>Address</th>
        </tr>

        <%
            List<Order> list = (List<Order>) request.getAttribute("orders");
            if (list != null && !list.isEmpty()) {
                for (Order o : list) {
        %>
        <tr>
            <td><%= o.getId() %></td>
            <td><%= o.getMedicineName() %></td>
            <td><%= o.getQuantity() %></td>
            <td>₹<%= o.getTotalPrice() %></td>
            <td><%= o.getCustomerName() %></td>
            <td><%= o.getMobile() %></td>
            <td><%= o.getEmail() %></td>
            <td><%= o.getAddress() %></td>
        </tr>
        <%
                }
            } else {
        %>
        <tr>
            <td colspan="8">No orders found</td>
        </tr>
        <%
            }
        %>
    </table>

</div>

</body>
</html>
