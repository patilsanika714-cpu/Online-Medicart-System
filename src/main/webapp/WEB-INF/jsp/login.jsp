<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>MediCare | Login</title>

<style>
body {
    margin: 0;
    height: 100vh;
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(to right, #43cea2, #185a9d);
    display: flex;
    justify-content: center;
    align-items: center;
}

.login-box {
    background: white;
    width: 380px;
    padding: 35px;
    border-radius: 15px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.2);
    text-align: center;
}

.login-box h2 {
    color: #185a9d;
    margin-bottom: 5px;
}

.login-box p {
    color: #555;
    margin-bottom: 25px;
}

.login-box input {
    width: 100%;
    padding: 12px;
    margin: 12px 0;
    border-radius: 8px;
    border: 1px solid #ccc;
    font-size: 15px;
}

.login-box button {
    width: 100%;
    padding: 12px;
    background: #185a9d;
    border: none;
    color: white;
    font-size: 16px;
    border-radius: 8px;
    cursor: pointer;
    margin-top: 15px;
}

.login-box button:hover {
    background: #0d3c6e;
}

.error {
    color: red;
    margin-top: 10px;
}
.icon {
    font-size: 45px;
}
</style>
</head>

<body>

<div class="login-box">
    <div class="icon">💊</div>
    <h2>MediCare Login</h2>
    <p>Admin Access – Online Medicine System</p>

    <form action="login" method="post">
        <input type="text" name="username" placeholder="Admin Username" required>
        <input type="password" name="password" placeholder="Password" required>
        <button type="submit">Login</button>
    </form>

    <div class="error">${error}</div>
</div>

</body>
</html>
