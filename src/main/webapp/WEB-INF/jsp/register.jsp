<%@ page language="java" contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
<title>MediCart | Registration</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: linear-gradient(to right, #e3f2fd, #ffffff);
}

.container {
    width: 400px;
    background: white;
    margin: 70px auto;
    padding: 25px;
    border-radius: 15px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.15);
}

h2 {
    text-align: center;
    color: #1976d2;
}

input {
    width: 100%;
    padding: 10px;
    margin-top: 12px;
    border-radius: 6px;
    border: 1px solid #ccc;
}

button {
    width: 100%;
    background: #1976d2;
    color: white;
    border: none;
    padding: 12px;
    margin-top: 18px;
    border-radius: 8px;
    font-size: 16px;
    cursor: pointer;
}

button:hover {
    background: #0d47a1;
}

.success {
    color: green;
    text-align: center;
    margin-top: 10px;
}
</style>
</head>

<body>

<div class="container">
    <h2>👤 User Registration</h2>

    <form action="register" method="post">
        <input type="text" name="name" placeholder="Full Name" required>
        <input type="email" name="email" placeholder="Email Address" required>
        <input type="password" name="password" placeholder="Password" required>
        <input type="text" name="mobile" placeholder="Mobile Number" required>

        <button type="submit">Register</button>
    </form>

    <div class="success">${msg}</div>

    <div style="text-align:center; margin-top:15px;">
        <a href="/">← Back to Home</a>
    </div>
</div>

</body>
</html>
