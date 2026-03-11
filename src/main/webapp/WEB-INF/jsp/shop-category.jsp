<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>MediCart | Medicine Explorer</title>

<style>
body {
    margin: 0;
    font-family: 'Segoe UI', sans-serif;
    background: #f4f7fb;
}

/* Layout */
.wrapper {
    display: flex;
    height: 100vh;
}

/* Sidebar */
.sidebar {
    width: 260px;
    background: #0d47a1;
    color: white;
    padding: 30px 20px;
}

.sidebar h2 {
    text-align: center;
    margin-bottom: 40px;
}

.sidebar a {
    display: block;
    padding: 14px;
    margin-bottom: 15px;
    text-decoration: none;
    color: white;
    background: rgba(255,255,255,0.15);
    border-radius: 8px;
    font-size: 18px;
}

.sidebar a:hover {
    background: #1976d2;
}

/* Content */
.content {
    flex: 1;
    padding: 50px;
}

.content h1 {
    color: #0d47a1;
}

.tiles {
    margin-top: 40px;
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
    gap: 30px;
}

.tile {
    background: white;
    padding: 35px;
    border-radius: 18px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.15);
    cursor: pointer;
    transition: 0.3s;
    text-align: center;
}

.tile:hover {
    transform: translateY(-10px);
}

.tile span {
    font-size: 55px;
}

.tile h3 {
    margin-top: 15px;
    color: #1976d2;
}

/* Footer */
.footer {
    margin-top: 40px;
}
.footer a {
    color: #1976d2;
    font-weight: bold;
    text-decoration: none;
}
</style>
</head>

<body>

<div class="wrapper">

    <!-- Sidebar -->
    <div class="sidebar">
        <h2>💊 MediCart</h2>
        <a href="medicines?type=tablets">Tablets</a>
        <a href="medicines?type=syrups">Syrups</a>
        <a href="medicines?type=capsules">Capsules</a>
        <a href="medicines?type=injections">Injections</a>
        <a href="medicines?type=ointments">Ointments</a>
        <a href="${pageContext.request.contextPath}/">🏠 Home</a>
    </div>

    <!-- Main Content -->
    <div class="content">
        <h1>Explore Medicines</h1>
        <p>Select a category to view available medicines</p>

        <div class="tiles">
            <div class="tile" onclick="location.href='tablets'">
                <span>💊</span>
                <h3>Tablets</h3>
            </div>

            <div class="tile" onclick="location.href='medicines?type=syrups'">
                <span>🧴</span>
                <h3>Syrups</h3>
            </div>

            <div class="tile" onclick="location.href='medicines?type=capsules'">
                <span>💊</span>
                <h3>Capsules</h3>
            </div>

            <div class="tile" onclick="location.href='medicines?type=injections'">
                <span>💉</span>
                <h3>Injections</h3>
            </div>

            <div class="tile" onclick="location.href='medicines?type=ointments'">
                <span>🧴</span>
                <h3>Ointments</h3>
            </div>
        </div>

        <div class="footer">
            <a href="${pageContext.request.contextPath}/">← Back to Home</a>
        </div>
    </div>

</div>

</body>
</html>
