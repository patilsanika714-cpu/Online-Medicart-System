<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Order Success</title>

<style>
body {
    font-family: Arial;
    background: #e8f5e9;
    text-align: center;
}

.box {
    background: white;
    width: 400px;
    margin: 80px auto;
    padding: 30px;
    border-radius: 15px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.2);
}

h2 {
    color: green;
}
.back {
    text-align: center;
    margin: 20px auto 40px;
}

.back a {
    display: inline-block;
    padding: 10px 18px;
    border-radius: 8px;
    text-decoration: none;
    font-weight: bold;
    color: #1976d2;
    border: 2px solid #1976d2;
    transition: 0.3s;
}

.back a:hover {
    background: #1976d2;
    color: white;
}

</style>
</head>

<body>

<div class="box">
    <h2>✅ Order Placed Successfully!</h2>
    <p>Thank you <b>${customerName}</b></p>
    <p>Total Amount: <b>₹${totalPrice}</b></p>
    <p>Your medicine will be delivered soon 💊</p>
</div>
<div class="back">
       <a href="tablets">← Back to Categories</a>
   </div>

</body>
</html>
