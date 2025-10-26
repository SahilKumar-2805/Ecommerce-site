<%@ page import="java.util.List, java.util.Map" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<jsp:include page="admin_data.jsp" />

<%
    int totalUsers = (Integer) request.getAttribute("totalUsers");
    int totalOrders = (Integer) request.getAttribute("totalOrders");
    double totalRevenue = (Double) request.getAttribute("totalRevenue");
    int stock = (Integer) request.getAttribute("stock");

    List<Map<String, Object>> recentOrders = (List<Map<String, Object>>) request.getAttribute("recentOrders");
    List<Map<String, Object>> lowStockAlerts = (List<Map<String, Object>>) request.getAttribute("lowStockAlerts");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: #f7f8fc;
            margin: 0;
            padding: 30px;
            color: #333;
        }

        h2 {
            text-align: center;
            margin-bottom: 30px;
            color: #444;
        }

        /* --- Dashboard Stats Cards --- */
        .dashboard-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
            justify-content: center;
        }

        .card {
            background: linear-gradient(135deg, #6e8efb, #a777e3);
            border-radius: 15px;
            padding: 25px;
            text-align: center;
            color: white;
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
            transition: all 0.3s ease;
        }

        .card:hover {
            transform: translateY(-8px);
            box-shadow: 0 15px 25px rgba(0,0,0,0.25);
        }

        .card h3 {
            font-size: 1.2rem;
            margin-bottom: 10px;
        }

        .card p {
            font-size: 2rem;
            font-weight: bold;
            margin: 0;
        }

        /* --- Sections for Lists --- */
        .dashboard-sections {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
            gap: 30px;
            margin-top: 40px;
        }

        .section {
            background: white;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
            padding: 20px;
            transition: transform 0.3s ease;
        }

        .section:hover {
            transform: translateY(-5px);
        }

        .section h3 {
            margin-bottom: 15px;
            color: black;
            text-align: center;
        }

        ul {
            list-style: none;
            padding: 0;
        }

        li {
            padding: 12px;
            margin-bottom: 10px;
            border-radius: 10px;
            background: #f9f9ff;
            box-shadow: 0 1px 3px rgba(0,0,0,0.1);
            transition: background 0.3s ease;
        }

        li:hover {
            background: #eef1ff;
        }

        @media (max-width: 768px) {
            body { padding: 15px; }
            h2 { font-size: 1.5rem; }
            .card p { font-size: 1.6rem; }
        }
    </style>
</head>
<body>

    <h2>Admin Dashboard Overview</h2>

    <!-- Key Stats Section -->
    <div class="dashboard-cards">
        <div class="card">
            <h3>Total Users</h3>
            <p><%= totalUsers %></p>
        </div>
        <div class="card">
            <h3>Total Orders</h3>
            <p><%= totalOrders %></p>
        </div>
        <div class="card">
            <h3>Total Revenue</h3>
            <p>Rs.<%= String.format("%.2f", totalRevenue) %></p>
        </div>
        <div class="card">
            <h3>Products in Stock</h3>
            <p><%= stock %></p>
        </div>
    </div>

    <!-- Recent Orders & Low Stock Alerts -->
    <div class="dashboard-sections">
        <div class="section">
            <h3>Recent Orders</h3>
            <ul>
                <% if (recentOrders != null && !recentOrders.isEmpty()) {
                    for (Map<String, Object> order : recentOrders) { %>
                        <li>
                            <strong>Order #<%= order.get("id") %></strong> - 
                            <%= order.get("status") %> | 
                            <small><%= order.get("created_at") %></small>
                        </li>
                <%  }
                } else { %>
                    <li>No recent orders found.</li>
                <% } %>
            </ul>
        </div>

        <div class="section">
            <h3>Low Stock Alerts</h3>
            <ul>
                <% if (lowStockAlerts != null && !lowStockAlerts.isEmpty()) {
                    for (Map<String, Object> product : lowStockAlerts) { %>
                        <li>
                            <strong><%= product.get("name") %></strong> 
                            — Stock: <%= product.get("stock") %>
                        </li>
                <%  }
                } else { %>
                    <li>All products have sufficient stock.</li>
                <% } %>
            </ul>
        </div>
    </div>

</body>
</html>
