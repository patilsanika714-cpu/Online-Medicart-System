<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*, com.example.demo.model.Medicine" %>

<!DOCTYPE html>
<html>
<head>
<title>MediCart | View Medicines</title>

<style>
body {
    font-family: 'Segoe UI', Arial, sans-serif;
    background: #f4f7fb;
    margin: 0;
    padding: 20px;
}

.container {
    max-width: 1100px;
    margin: auto;
    background: white;
    padding: 25px;
    border-radius: 14px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.12);
}

h2 {
    text-align: center;
    color: #1976d2;
    margin-bottom: 20px;
}

table {
    width: 100%;
    border-collapse: collapse;
}

th, td {
    padding: 12px;
    text-align: center;
    border-bottom: 1px solid #ddd;
}

th {
    background: #1976d2;
    color: white;
}

tr:hover {
    background: #f1f5ff;
}

.back {
    margin-top: 20px;
    text-align: center;
}

.back a {
    text-decoration: none;
    color: white;
    background: #1976d2;
    padding: 10px 18px;
    border-radius: 8px;
    font-weight: 500;
}

.back a:hover {
    background: #0d47a1;
}
</style>
</head>

<body>

<div class="container">
    <h2>📦 All Available Medicines</h2>

    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Category</th>
            <th>Price (₹)</th>
            <th>Quantity</th>
            <th>Expiry Date</th>
        </tr>

        <%
            List<Medicine> list = (List<Medicine>) request.getAttribute("medicines");
            if (list != null && !list.isEmpty()) {
                for (Medicine m : list) {
        %>
        <tr>
            <td><%= m.getId() %></td>
            <td><%= m.getName() %></td>
            <td><%= m.getCategory() %></td>
            <td><%= m.getPrice() %></td>
            <td><%= m.getQuantity() %></td>
            <td><%= m.getExpiryDate() %></td>
        </tr>
        <%
                }
            } else {
        %>
        <tr>
            <td colspan="6">No medicines found</td>
        </tr>
        <%
            }
        %>
    </table>

    <div class="back">
        <a href="Admindashboard">← Back to Dashboard</a>
    </div>
</div>

</body>
</html>
