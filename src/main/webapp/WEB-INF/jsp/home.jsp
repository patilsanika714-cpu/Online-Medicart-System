<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>MediCart | Online Medicine Shopping</title>

<style>
body {
    margin: 0;
    font-family: Arial, sans-serif;
    background-color: #f5f7fa;
}

/* Header */
.header {
    background-color: #1e90ff;
    color: white;
    padding: 15px;
    text-align: center;
    font-size: 28px;
    font-weight: bold;
}

/* Navbar */
.navbar {
    background-color: #ffffff;
    padding: 10px;
    text-align: center;
    box-shadow: 0 2px 5px rgba(0,0,0,0.1);
}

.navbar a {
    margin: 0 15px;
    text-decoration: none;
    color: #1e90ff;
    font-size: 18px;
    font-weight: bold;
}

.navbar a:hover {
    color: #ff5722;
}

/* Hero Section */
.hero {
    background-color: #e3f2fd;
    padding: 60px;
    text-align: center;
}

.hero h1 {
    font-size: 40px;
    color: #0d47a1;
}

.hero p {
    font-size: 18px;
    color: #333;
    margin-top: 10px;
}

.hero button {
    margin-top: 20px;
    padding: 12px 25px;
    font-size: 16px;
    background-color: #1e90ff;
    color: white;
    border: none;
    border-radius: 5px;
    cursor: pointer;
}

.hero button:hover {
    background-color: #1565c0;
}

/* Services */
.services {
    padding: 40px;
    text-align: center;
}

.services h2 {
    color: #1e90ff;
}

.service-box {
    display: inline-block;
    width: 250px;
    background: white;
    margin: 15px;
    padding: 20px;
    border-radius: 10px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.1);
}

/* Medicines */
.medicines {
    padding: 40px;
    background-color: #ffffff;
    text-align: center;
}

.medicine-card {
    display: inline-block;
    width: 220px;
    margin: 15px;
    padding: 15px;
    border-radius: 10px;
    background-color: #f1f8ff;
    box-shadow: 0 2px 8px rgba(0,0,0,0.1);
}

.medicine-card button {
    background-color: #1e90ff;
    color: white;
    border: none;
    padding: 8px 15px;
    border-radius: 5px;
    cursor: pointer;
}

/* Footer */
.footer {
    background-color: #1e90ff;
    color: white;
    text-align: center;
    padding: 15px;
    margin-top: 30px;
}
</style>
</head>

<body>

<div class="header">
    MediCart – Online Medicine Shopping System
</div>

<div class="navbar">
    <a href="home.jsp">Home</a>
    <a href="medicines">Medicines</a>
    <a href="login">Login</a>
    <a href="register">Register</a>
   <a href="contact">📞 Contact</a>
</div>

<div class="hero">
    <h1>Your Health, Our Priority 💊</h1>
    <p>Buy genuine medicines online at affordable prices</p>
    <button onclick="location.href='shop'">Shop Medicines</button>
</div>

<div class="services">
    <h2>Why Choose MediCart?</h2>
    <div class="service-box">
        <h3>✔ Genuine Medicines</h3>
        <p>100% authentic & verified medicines</p>
    </div>
    <div class="service-box">
        <h3>🚚 Fast Delivery</h3>
        <p>Quick & safe doorstep delivery</p>
    </div>
    <div class="service-box">
        <h3>💰 Best Prices</h3>
        <p>Affordable prices & great offers</p>
    </div>
</div>

<div class="medicines">
    <h2>Popular Medicines</h2>
    <div class="medicine-card">
        <h3>Paracetamol</h3>
        <p>₹30</p>
        <button>Add to Cart</button>
    </div>
    <div class="medicine-card">
        <h3>Cetirizine</h3>
        <p>₹25</p>
        <button>Add to Cart</button>
    </div>
    <div class="medicine-card">
        <h3>Vitamin C</h3>
        <p>₹120</p>
        <button>Add to Cart</button>
    </div>
</div>

<div class="footer">
    © 2026 MediCart | sanika patil
</div>

</body>
</html>
