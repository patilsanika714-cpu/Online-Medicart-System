<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>MediCart | Add Medicine</title>

<script>
    if (window.history.replaceState) {
        window.history.replaceState(null, null, window.location.href);
    }
</script>

<style>
body {
    margin: 0;
    font-family: 'Segoe UI', Arial, sans-serif;
    background: linear-gradient(120deg, #e3f2fd, #f4f7fb);
}

/* Card */
.card {
    width: 420px;
    margin: 70px auto;
    background: white;
    border-radius: 16px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.15);
    overflow: hidden;
}

/* Header */
.card-header {
    background: linear-gradient(135deg, #1976d2, #0d47a1);
    color: white;
    padding: 20px;
    text-align: center;
}

.card-header h2 {
    margin: 0;
    font-weight: 600;
}

/* Body */
.card-body {
    padding: 25px;
}

/* Inputs */
input, select {
    width: 100%;
    padding: 12px;
    margin: 10px 0;
    border-radius: 8px;
    border: 1px solid #ccc;
    font-size: 14px;
}

input:focus, select:focus {
    outline: none;
    border-color: #1976d2;
}

/* Button */
button {
    width: 100%;
    padding: 12px;
    background: #1976d2;
    color: white;
    border: none;
    border-radius: 8px;
    font-size: 16px;
    cursor: pointer;
    margin-top: 15px;
}

button:hover {
    background: #0d47a1;
}

/* Success message */
.success {
    background: #e8f5e9;
    color: #2e7d32;
    padding: 10px;
    border-radius: 6px;
    text-align: center;
    margin-bottom: 15px;
    font-weight: bold;
}

/* Footer */
.card-footer {
    text-align: center;
    padding: 15px;
    background: #f9f9f9;
}

.card-footer a {
    text-decoration: none;
    color: #1976d2;
    font-weight: 500;
}
</style>
</head>

<body>

<div class="card">

    <div class="card-header">
        <h2>➕ Add New Medicine</h2>
    </div>

    <div class="card-body">

        <%
            String msg = (String) request.getAttribute("successMsg");
            if (msg != null) {
        %>
            <div class="success"><%= msg %></div>
        <%
            }
        %>

        <form action="addMedicine" method="post">

            <input type="text" name="name" placeholder="Medicine Name" required>

            <select name="category" required>
                <option value="">Select Category</option>
                <option>Tablet</option>
                <option>Syrup</option>
                <option>Injection</option>
                <option>Capsule</option>
                <option>Ointment</option>
            </select>

            <input type="number" name="price" placeholder="Price (₹)" required>

            <input type="number" name="quantity" placeholder="Quantity" required>

            <input type="date" name="expiryDate" required>

            <button type="submit">Save Medicine</button>
        </form>
    </div>

    <div class="card-footer">
        <a href="Admindashboard">← Back to Dashboard</a>
    </div>

</div>

</body>
</html>
