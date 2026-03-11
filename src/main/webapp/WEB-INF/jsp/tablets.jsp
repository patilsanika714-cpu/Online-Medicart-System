<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>MediCart | Tablets</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: #f4f7fb;
    margin: 0;
}

/* Container */
.container {
    width: 1000px;
    margin: 40px auto;
}

h1 {
    text-align: center;
    color: #1976d2;
}

/* Grid */
.grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
    gap: 25px;
    margin-top: 40px;
}

/* Card */
.card {
    background: white;
    padding: 20px;
    border-radius: 15px;
    box-shadow: 0 6px 15px rgba(0,0,0,0.15);
    text-align: center;
}

.card h3 {
    color: #333;
    margin-bottom: 10px;
}

.card p {
    font-size: 18px;
    font-weight: bold;
    color: #1976d2;
    margin-bottom: 15px;
}

/* Buttons */
.order-btn {
    background: #2e7d32;
    color: white;
    border: none;
    padding: 8px 15px;
    border-radius: 6px;
    cursor: pointer;
    width: 100%;
    margin-bottom: 8px;
}

.order-btn:hover {
    background: #1b5e20;
}

.cart-btn {
    background: #1976d2;
    color: white;
    border: none;
    padding: 8px 15px;
    border-radius: 6px;
    cursor: pointer;
    width: 100%;
}

.cart-btn:hover {
    background: #0d47a1;
}

/* Back link */
.back {
    text-align: center;
    margin-top: 30px;
}

.back a {
    text-decoration: none;
    font-weight: bold;
    color: #1976d2;
}
</style>
</head>

<body>

<div class="container">
    <h1>💊 Tablet Medicines</h1>

    <div class="grid">

        <!-- Medicine 1 -->
        <div class="card">
            <h3>Paracetamol 500mg</h3>
            <p>₹30</p>

			<button class="order-btn"
			onclick="location.href='placeOrder?name=Paracetamol&price=30'">
                Place Order
            </button>

            <button class="cart-btn"
                onclick="location.href='addToCart?name=Paracetamol&price=30'">
                Add to Cart
            </button>
        </div>

        <!-- Medicine 2 -->
        <div class="card">
            <h3>Crocin</h3>
            <p>₹35</p>

			<button class="order-btn"
						onclick="location.href='placeOrder?name=Paracetamol&price=30'">
			                Place Order
			            </button>

            <button class="cart-btn"
                onclick="location.href='addToCart?name=Crocin&price=35'">
                Add to Cart
            </button>
        </div>

        <!-- Medicine 3 -->
        <div class="card">
            <h3>Aspirin</h3>
            <p>₹40</p>

            <button class="order-btn"
                onclick="location.href='addToCart?name=Aspirin&price=40'">
                Place Order
            </button>

            <button class="cart-btn"
                onclick="location.href='addToCart?name=Aspirin&price=40'">
                Add to Cart
            </button>
        </div>

        <!-- Medicine 4 -->
        <div class="card">
            <h3>Azithromycin</h3>
            <p>₹120</p>

			<button class="order-btn"
						onclick="location.href='placeOrder?name=Paracetamol&price=30'">
			                Place Order
			            </button>

            <button class="cart-btn"
                onclick="location.href='addToCart?name=Azithromycin&price=120'">
                Add to Cart
            </button>
        </div>

        <!-- Medicine 5 -->
        <div class="card">
            <h3>Metformin</h3>
            <p>₹60</p>

			<button class="order-btn"
						onclick="location.href='placeOrder?name=Paracetamol&price=30'">
			                Place Order
			            </button>s

            <button class="cart-btn"
                onclick="location.href='addToCart?name=Metformin&price=60'">
                Add to Cart
            </button>
        </div>

    </div>

    <div class="back">
        <a href="shop">← Back to Categories</a>
    </div>
</div>

</body>
</html>
