
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <style>
/* Reset */
:root {
    --primary-bg: #2c3e50;     /* Deep Blue */
    --hover-bg: #3498db;       /* Bright Blue Accent */
    --text-color: #ecf0f1;     /* Light Gray / White */
    --footer-accent: #16a085;  /* Teal Accent */
}

body {
    margin: 0;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    padding-top: 60px; /* Space for fixed navbar */
}

/* Navbar Styling */
.navbar {
    position: fixed;
    top: 0;
    width: 100%;
    height: 50px; /* Smaller height */
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 0 30px;
    background: var(--primary-bg);
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.3);
    z-index: 1000;
}

.navbar-left {
    color: var(--text-color);
    font-size: 1.3rem;
    font-weight: bold;
}

.navbar-right {
    display: flex;
    gap: 20px;
    margin-right: 30px;
}

.navbar-right a {
    color: var(--text-color);
    text-decoration: none;
    font-size: 0.95rem;
    padding: 6px 12px;
    border-radius: 5px;
    transition: background-color 0.3s ease, color 0.3s ease;
}

.navbar-right a:hover {
    background-color: var(--hover-bg);
    color: #fff;
}

/* Responsive Design */
@media (max-width: 768px) {
    .navbar {
        padding: 0 20px;
    }
    .navbar-left {
        font-size: 1.1rem;
    }
    .navbar-right {
        gap: 10px;
    }
    .navbar-right a {
        font-size: 0.85rem;
        padding: 5px 10px;
    }
}

@media (max-width: 480px) {
    .navbar {
        padding: 0 10px;
    }
    .navbar-right {
        flex-wrap: wrap;
        gap: 8px;
        
    }
}

        </style>
    </head>
    <body>
        <!-- Navbar -->
    <nav class="navbar">
        <div class="navbar-left">
            <h1>S MART</h1>
        </div>
        <div class="navbar-right">
            <a href="user_dashboard.jsp">Home</a>
            <a href="#">About</a>
            <a href="#">Contact</a>
            <a href="login.jsp">Login</a>
        </div>
    </nav>
    </body>
</html>
