<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>

<%
String action = request.getParameter("action");
String productIdParam = request.getParameter("product_id");

// Ensure product_id and session user exist
if (productIdParam == null || session.getAttribute("user_id") == null) {
    out.println("<script>alert('Session expired or invalid request! Please login again.'); location='login.jsp';</script>");
    return;
}

int productId = Integer.parseInt(productIdParam);
int userId = (Integer) session.getAttribute("user_id");

Connection conn = null;

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/ecomdb", "root", "sahil2804");

    if ("addToCart".equals(action)) {
        // ? Check if user has a cart
        PreparedStatement checkCart = conn.prepareStatement("SELECT id FROM carts WHERE user_id=?");
        checkCart.setInt(1, userId);
        ResultSet rc = checkCart.executeQuery();
        int cartId;

        if (rc.next()) {
            cartId = rc.getInt("id");
        } else {
            PreparedStatement createCart = conn.prepareStatement(
                "INSERT INTO carts (user_id) VALUES (?)", Statement.RETURN_GENERATED_KEYS);
            createCart.setInt(1, userId);
            createCart.executeUpdate();
            ResultSet keys = createCart.getGeneratedKeys();
            keys.next();
            cartId = keys.getInt(1);
            keys.close();
            createCart.close();
        }

        // ? Add product to cart_items
        PreparedStatement addItem = conn.prepareStatement(
            "INSERT INTO cart_items (cart_id, product_id, quantity) VALUES (?, ?, 1) " +
            "ON DUPLICATE KEY UPDATE quantity = quantity + 1");
        addItem.setInt(1, cartId);
        addItem.setInt(2, productId);
        addItem.executeUpdate();
        addItem.close();

        out.println("<script>alert('Product added to cart!'); location='user_dashboard.jsp';</script>");

    } else if ("buyNow".equals(action)) {
        // ? Create new order
        PreparedStatement createOrder = conn.prepareStatement(
            "INSERT INTO orders (user_id, total_amount, status, created_at) " +
            "VALUES (?, (SELECT price FROM products WHERE id=?), 'Pending', NOW())",
            Statement.RETURN_GENERATED_KEYS);
        createOrder.setInt(1, userId);
        createOrder.setInt(2, productId);
        createOrder.executeUpdate();
        ResultSet keys = createOrder.getGeneratedKeys();
        keys.next();
        int orderId = keys.getInt(1);
        keys.close();
        createOrder.close();

        // ? Add order item
        PreparedStatement addOrderItem = conn.prepareStatement(
            "INSERT INTO order_items (order_id, product_id, quantity, price) " +
            "VALUES (?, ?, 1, (SELECT price FROM products WHERE id=?))");
        addOrderItem.setInt(1, orderId);
        addOrderItem.setInt(2, productId);
        addOrderItem.setInt(3, productId);
        addOrderItem.executeUpdate();
        addOrderItem.close();

        out.println("<script>alert('Order placed successfully!'); location='user_dashboard.jsp';</script>");
    }

} catch (Exception e) {
    e.printStackTrace();
    out.println("<script>alert('Error: " + e.getMessage().replace("'", "\\'") + "');</script>");
} finally {
    try { if (conn != null) conn.close(); } catch (Exception ex) {}
}
%>
