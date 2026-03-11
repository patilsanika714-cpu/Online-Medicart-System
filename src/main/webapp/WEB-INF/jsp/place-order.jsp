<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Place Order</title>

<style>
body {
    font-family: Arial;
    background: #f4f7fb;
}

.container {
    width: 450px;
    background: white;
    margin: 40px auto;
    padding: 25px;
    border-radius: 15px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.2);
}

h2 {
    text-align: center;
    color: #1976d2;
}

.medicine {
    text-align: center;
    font-size: 18px;
    margin-bottom: 20px;
}

.qty {
    text-align: center;
    margin: 20px 0;
}

.qty input {
    width: 120px;
    padding: 8px;
    font-size: 18px;
    text-align: center;
}

.total {
    text-align: center;
    font-size: 20px;
    font-weight: bold;
    color: green;
    margin: 15px 0;
}

input, textarea {
    width: 100%;
    padding: 8px;
    margin-top: 8px;
}

button.submit {
    background: #1976d2;
    color: white;
    border: none;
    padding: 12px;
    margin-top: 15px;
    width: 100%;
    cursor: pointer;
    border-radius: 6px;
    font-size: 16px;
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

<script>
let price = ${price};

function updatePrice() {
    let qty = document.getElementById("quantity").value;
    if (qty < 1) qty = 1;
    let total = price * qty;
    document.getElementById("total").innerText = total;
    document.getElementById("totalPrice").value = total;
}
</script>
</head>

<body>

<div class="container">
    <h2>🛒 Place Order</h2>

    <div class="medicine">
        💊 <b>${medicineName}</b><br>
        Price per unit: ₹${price}
    </div>

    <form action="confirmOrder" method="post">

        <!-- Quantity -->
        <div class="qty">
            <label><b>Quantity</b></label><br><br>
            <input type="number"
                   id="quantity"
                   name="quantity"
                   value="1"
                   min="1"
                   oninput="updatePrice()">
        </div>

        <!-- Total -->
        <div class="total">
            Total ₹<span id="total">${price}</span>
        </div>

        <input type="hidden" id="totalPrice" name="totalPrice" value="${price}">
        <input type="hidden" name="medicineName" value="${medicineName}">

        <!-- Customer Details -->
        <input type="text" name="customerName" placeholder="Full Name" required>
        <input type="text" name="mobile" placeholder="Mobile Number" required>
        <input type="email" name="email" placeholder="Email ID" required>
        <textarea name="address" placeholder="Delivery Address" required></textarea>

        <button class="submit">Confirm Order</button>
    </form>
</div>
<div class="back">
       <a href="tablets">← Back to Categories</a>
   </div>
</body>
</html>
