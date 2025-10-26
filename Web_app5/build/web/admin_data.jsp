<%@ page import="java.sql.*, java.util.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
       
<%
    String url = "jdbc:mysql://localhost:3306/ecomdb";
    String user = "root";
    String password = "sahil2804";

    Connection con = null;
    Statement stmt = null;

    int totalUsers = 0;
    int totalOrders = 0;
    double totalRevenue = 0.0;
    int stock = 0;

    List<Map<String, Object>> recentOrders = new ArrayList<>();
    List<Map<String, Object>> lowStockAlerts = new ArrayList<>();

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection(url, user, password);
        stmt = con.createStatement();

        // Total Users
        ResultSet rs1 = stmt.executeQuery("SELECT COUNT(*) FROM users");
        if (rs1.next()) {
            totalUsers = rs1.getInt(1);
        }

        // Total Orders
        ResultSet rs2 = stmt.executeQuery("SELECT COUNT(*) FROM orders");
        if (rs2.next()) {
            totalOrders = rs2.getInt(1);
        }

        // Total Revenue
        ResultSet rs3 = stmt.executeQuery("SELECT SUM(total_amount) FROM orders WHERE status != 'Cancelled'");
        if (rs3.next()) {
            totalRevenue = rs3.getDouble(1);
        }

        // Products in Stock
        ResultSet rs4 = stmt.executeQuery("SELECT SUM(stock) FROM products");
        if (rs4.next()) {
            stock = rs4.getInt(1);
        }

        // Recent Orders
        ResultSet rs5 = stmt.executeQuery("SELECT id, status, created_at FROM orders ORDER BY created_at DESC LIMIT 5");
        while (rs5.next()) {
            Map<String, Object> order = new HashMap<>();
            order.put("id", rs5.getInt("id"));
            order.put("status", rs5.getString("status"));
            order.put("created_at", rs5.getTimestamp("created_at"));
            recentOrders.add(order);
        }

        // Low Stock Alerts
        ResultSet rs6 = stmt.executeQuery("SELECT id, name, stock FROM products WHERE stock < 5");
        while (rs6.next()) {
            Map<String, Object> product = new HashMap<>();
            product.put("id", rs6.getInt("id"));
            product.put("name", rs6.getString("name"));
            product.put("stock", rs6.getInt("stock"));
            lowStockAlerts.add(product);
        }

    } catch(Exception e) {
        e.printStackTrace();
    } finally {
        if(stmt != null) try { stmt.close(); } catch(Exception ignored) {}
        if(con != null) try { con.close(); } catch(Exception ignored) {}
    }

    // Pass data as request attributes
    request.setAttribute("totalUsers", totalUsers);
    request.setAttribute("totalOrders", totalOrders);
    request.setAttribute("totalRevenue", totalRevenue);
    request.setAttribute("stock", stock);
    request.setAttribute("recentOrders", recentOrders);
    request.setAttribute("lowStockAlerts", lowStockAlerts);
%>

    </body>
</html>
