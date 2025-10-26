<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*, java.math.BigDecimal" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Admin | Order Details</title>
<style>
body {
  font-family: 'Poppins', sans-serif;
  margin: 0;
  background-color: #f5f7fa;
  color: #333;
}
.container {
  width: 90%;
  max-width: 1000px;
  margin: 50px auto;
  background: #fff;
  border-radius: 12px;
  box-shadow: 0 4px 10px rgba(0,0,0,0.1);
  padding: 25px 30px;
}
h2 {
  text-align: center;
  color: #2c3e50;
  margin-bottom: 25px;
  font-weight: 700;
}
.order-summary {
  background: #f1f4f8;
  border-left: 5px solid #007bff;
  padding: 15px;
  margin-bottom: 25px;
  border-radius: 6px;
}
.order-summary p {
  margin: 5px 0;
  font-size: 1rem;
}
table {
  width: 100%;
  border-collapse: collapse;
  margin-top: 15px;
}
th, td {
  padding: 12px;
  text-align: center;
  border-bottom: 1px solid #ddd;
}
th {
  background-color: #007bff;
  color: white;
  text-transform: uppercase;
  font-size: 0.9rem;
}
tr:hover {
  background-color: #f9fafc;
}
.total {
  text-align: right;
  font-weight: 600;
  font-size: 1.1rem;
  margin-top: 15px;
}
.back-btn {
  display: block;
  width: 180px;
  margin: 30px auto 0;
  background: #007bff;
  color: white;
  border: none;
  padding: 10px 18px;
  font-size: 1rem;
  border-radius: 6px;
  cursor: pointer;
  transition: background 0.3s;
}
.back-btn:hover {
  background: #0056b3;
}
</style>
</head>
<body>

<div class="container">
  <h2>Order Details</h2>

  <%
    int orderId = Integer.parseInt(request.getParameter("orderId"));
    BigDecimal totalAmount = BigDecimal.ZERO;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/ecomdb","root","sahil2804");

        // Fetch order info
        PreparedStatement orderStmt = conn.prepareStatement(
            "SELECT o.id, o.status, o.total_amount, o.created_at, o.assigned_staff, u.name, u.email " +
            "FROM orders o JOIN users u ON o.user_id = u.id WHERE o.id = ?");
        orderStmt.setInt(1, orderId);
        ResultSet orderRs = orderStmt.executeQuery();

        if(orderRs.next()) {
            totalAmount = orderRs.getBigDecimal("total_amount");
  %>

  <div class="order-summary">
    <p><b>Order ID:</b> <%= orderRs.getInt("id") %></p>
    <p><b>Customer Name:</b> <%= orderRs.getString("name") %></p>
    <p><b>Email:</b> <%= orderRs.getString("email") %></p>
    <p><b>Status:</b> <%= orderRs.getString("status") %></p>
    <p><b>Assigned Staff:</b> <%= orderRs.getString("assigned_staff") != null ? orderRs.getString("assigned_staff") : "Not Assigned" %></p>
    <p><b>Order Date:</b> <%= orderRs.getTimestamp("created_at") %></p>
  </div>

  <table>
    <thead>
      <tr>
        <th>Product Name</th>
        <th>Price (Rs.)</th>
        <th>Quantity</th>
        <th>Subtotal (Rs.)</th>
      </tr>
    </thead>
    <tbody>
  <%
        PreparedStatement ps = conn.prepareStatement(
          "SELECT p.name, oi.price, oi.quantity " +
          "FROM order_items oi JOIN products p ON oi.product_id = p.id WHERE oi.order_id = ?");
        ps.setInt(1, orderId);
        ResultSet rs = ps.executeQuery();
        boolean hasItems = false;

        while(rs.next()) {
          hasItems = true;
          BigDecimal price = rs.getBigDecimal("price");
          int qty = rs.getInt("quantity");
          BigDecimal subtotal = price.multiply(new BigDecimal(qty));
  %>
      <tr>
        <td><%= rs.getString("name") %></td>
        <td><%= price %></td>
        <td><%= qty %></td>
        <td><%= subtotal %></td>
      </tr>
  <%
        }
        if(!hasItems) {
  %>
      <tr><td colspan="4">No items found for this order.</td></tr>
  <%
        }
  %>
    </tbody>
  </table>

  <div class="total">Total Amount: Rs.<%= totalAmount %></div>

  <%
      } else {
  %>
        <p style="text-align:center;">Order not found!</p>
  <%
      }
      conn.close();
    } catch(Exception e) {
      out.print("Error: " + e.getMessage());
      e.printStackTrace();
    }
  %>

  <button class="back-btn" onclick="window.location.href='order_management.jsp'">? Back to Orders</button>
</div>

<!-- Footer -->
<%@ include file="footer1.jsp" %>

</body>
</html>
