<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>

<%
if (session.getAttribute("user_id") == null) {
    out.println("<script>alert('Please login first!'); location='login.jsp';</script>");
    return;
}

int userId = (Integer) session.getAttribute("user_id");
double total = Double.parseDouble(request.getParameter("total"));

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/ecomdb","root","sahil2804");

    // ? Create new order
    PreparedStatement orderPs = conn.prepareStatement(
        "INSERT INTO orders (user_id, total_amount, status, created_at) VALUES (?, ?, 'Pending', NOW())",
        Statement.RETURN_GENERATED_KEYS);
    orderPs.setInt(1, userId);
    orderPs.setDouble(2, total);
    orderPs.executeUpdate();
    ResultSet orderKeys = orderPs.getGeneratedKeys();
    orderKeys.next();
    int orderId = orderKeys.getInt(1);

    // ? Copy cart items to order_items
    String copyItems = "INSERT INTO order_items (order_id, product_id, quantity, price) " +
                       "SELECT ?, ci.product_id, ci.quantity, p.price " +
                       "FROM cart_items ci " +
                       "JOIN carts c ON ci.cart_id = c.id " +
                       "JOIN products p ON ci.product_id = p.id " +
                       "WHERE c.user_id = ?";
    PreparedStatement copyPs = conn.prepareStatement(copyItems);
    copyPs.setInt(1, orderId);
    copyPs.setInt(2, userId);
    copyPs.executeUpdate();

    // ? Clear the user's cart
    PreparedStatement clearPs = conn.prepareStatement(
        "DELETE ci FROM cart_items ci JOIN carts c ON ci.cart_id = c.id WHERE c.user_id = ?");
    clearPs.setInt(1, userId);
    clearPs.executeUpdate();

    out.println("<script>alert('Order confirmed successfully!'); location='user_dashboard.jsp';</script>");

    conn.close();
} catch (Exception e) {
    out.print("Error: " + e.getMessage());
}
%>

