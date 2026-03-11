<%@ page language="java" contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
<title>MediCart | Contact Us</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: #f4f7fb;
    margin: 0;
}

.container {
    width: 500px;
    background: white;
    margin: 60px auto;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.1);
}

h2 {
    text-align: center;
    color: #1976d2;
}

input, textarea {
    width: 100%;
    padding: 10px;
    margin-top: 10px;
    border-radius: 6px;
    border: 1px solid #ccc;
}

button {
    width: 100%;
    background: #1976d2;
    color: white;
    border: none;
    padding: 12px;
    margin-top: 15px;
    border-radius: 6px;
    font-size: 16px;
    cursor: pointer;
}

button:hover {
    background: #0d47a1;
}

.success {
    text-align: center;
    color: green;
    margin-top: 10px;
    font-weight: bold;
}

.back {
    text-align: center;
    margin-top: 15px;
}

.back a {
    text-decoration: none;
    color: #1976d2;
    font-weight: bold;
}
.back a:hover {
    text-decoration: underline;
}
</style>
</head>

<body>

<div class="container">
    <h2>📞 Contact Us</h2>

    <form action="${pageContext.request.contextPath}/saveContact" method="post">
        <input type="text" name="name" placeholder="Your Name" required>
        <input type="email" name="email" placeholder="Your Email" required>
        <input type="text" name="subject" placeholder="Subject" required>
        <textarea name="message" rows="4" placeholder="Your Message" required></textarea>

        <button type="submit">Send Message</button>
    </form>

    <!-- Back to Home Button -->
    <div class="back">
        <a href="${pageContext.request.contextPath}/">
            ← Back to Home
        </a>
    </div>

    <!-- Success Message -->
    <div class="success">
        ${msg}
    </div>
</div>

</body>
</html>
