<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>MediCart | Cart</title>

<style>
body {
    font-family: 'Segoe UI', Arial, sans-serif;
    background: #f4f7fb;
}

/* Card */
.cart {
    width: 420px;
    margin: 90px auto;
    background: white;
    padding: 28px;
    border-radius: 18px;
    box-shadow: 0 12px 28px rgba(0,0,0,0.18);
    text-align: center;
}

.icon {
    font-size: 55px;
}

h2 {
    color: #1976d2;
    margin-bottom: 10px;
}

.price {
    color: #555;
    font-size: 16px;
}

/* Quantity Stepper */
.qty {
    margin: 20px 0;
    display: flex;
    justify-content: center;
    align-items: center;
    gap: 10px;
}

.qty button {
    width: 35px;
    height: 35px;
    font-size: 20px;
    border-radius: 6px;
    border: 1px solid #1976d2;
    background: white;
    color: #1976d2;
    cursor: pointer;
}

.qty input {
    width: 50px;
    text-align: center;
    font-size: 16px;
    border-radius: 6px;
    border: 1px solid #1976d2;
}

/* Total */
.total {
    background: #e3f2fd;
    margin: 20px 0;
    padding: 15px;
    border-radius: 12px;
    font-size: 22px;
    font-weight: bold;
    color: #0d47a1;
}

/* Buttons */
.btn {
    width: 100%;
    padding: 12px;
    font-size: 16px;
    border-radius: 10px;
    border: none;
    cursor: pointer;
}

.order {
    background: #2e7d32;
    color: white;
    margin-bottom: 10px;
}

.order:hover {
    background: #1b5e20;
}

.back {
    background: transparent;
    border: 2px solid #1976d2;
    color: #1976d2;
}

.back:hover {
    background: #1976d2;
    color: white;
}
</style>

<script>
let price = ${price};

function updateTotal() {
    let qty = parseInt(document.getElementById("qty").value);
    document.getElementById("total").innerText = "₹ " + (price * qty);
}

function changeQty(val) {
    let qtyInput = document.getElementById("qty");
    let qty = parseInt(qtyInput.value);
    qty += val;
    if (qty < 1) qty = 1;      // minimum 1
    if (qty > 99) qty = 99;    // optional maximum 99
    qtyInput.value = qty;
    updateTotal();
}

window.onload = updateTotal;
</script>
</head>

<body>

<div class="cart">

    <div class="icon">💊</div>

    <h2>${name}</h2>

    <div class="price">
        Price per unit: ₹ ${price}
    </div>

    <!-- Quantity Stepper -->
    <div class="qty">
        <button type="button" onclick="changeQty(-1)">-</button>
        <input type="text" id="qty" value="1" readonly>
        <button type="button" onclick="changeQty(1)">+</button>
    </div>

    <!-- Total -->
    <div class="total">
        Total: <span id="total">₹ ${price}</span>
    </div>

    <button class="btn order"
        onclick="location.href='placeOrder?name=${name}&price='+(${price}*document.getElementById('qty').value)">
        Proceed to Order
    </button>

    <button class="btn back"
        onclick="location.href='tablets'">
        ← Back to Tablets
    </button>

</div>

</body>
</html>
