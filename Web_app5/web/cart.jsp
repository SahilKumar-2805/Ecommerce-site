<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>My Cart</title>
<style>
body {
  font-family: 'Segoe UI', sans-serif;
  background: #eef2f7;
  margin: 0;
  padding: 0;
}
.container {
  width: 90%;
  margin: 30px auto;
  background: #fff;
  border-radius: 10px;
  box-shadow: 0 4px 15px rgba(0,0,0,0.1);
  padding: 20px;
}
h2 {
  text-align: center;
  color: #333;
  margin-bottom: 25px;
}
.table-wrapper {
  overflow-x: auto;
}
.cart-table {
  width: 100%;
  border-collapse: collapse;
  border-radius: 10px;
  overflow: hidden;
}
.cart-table th, .cart-table td {
  padding: 12px;
  text-align: center;
  border-bottom: 1px solid #ddd;
}
.cart-table th {
  background: #007bff;
  color: #fff;
}
.btn {
  padding: 6px 12px;
  border: none;
  border-radius: 6px;
  cursor: pointer;
}
.remove-btn {
  background: #dc3545;
  color: #fff;
}
.checkout-btn {
  background: #28a745;
  color: #fff;
  display: block;
  margin: 20px auto;
  font-size: 1rem;
}
.total {
  text-align: right;
  font-weight: bold;
  padding: 15px 0;
}
.footer {
    background: #2c3e50;
    color: #ecf0f1;
    padding: 40px 20px;
}

.footer-container {
    display: flex;
    justify-content: space-between;
    flex-wrap: wrap;
    gap: 30px;
    max-width: 1200px;
    margin: 0 auto;
}

.footer-section {
    flex: 1 1 220px;
    min-width: 200px;
}

.footer-section h3 {
    margin-bottom: 15px;
    font-size: 1.2rem;
    color: var(--footer-accent);
}

.footer-section p,
.footer-section a {
    font-size: 0.9rem;
    color: var(--text-color);
    line-height: 1.5;
}

.footer-section ul {
    list-style: none;
    padding: 0;
}

.footer-section ul li {
    margin-bottom: 10px;
}

.footer-section ul li a {
    text-decoration: none;
    transition: color 0.3s ease;
}

.footer-section ul li a:hover {
    color: var(--footer-accent);
}

.footer-section.contact p {
    margin-bottom: 8px;
}

.footer-section.newsletter form {
    display: flex;
    gap: 10px;
    margin-top: 10px;
}

.footer-section.newsletter input {
    padding: 10px;
    border: none;
    border-radius: 4px;
    flex: 1;
    outline: none;
}

.footer-section.newsletter button {
    padding: 10px 15px;
    border: none;
    background-color: var(--footer-accent);
    color: #fff;
    border-radius: 4px;
    cursor: pointer;
    transition: background-color 0.3s ease;
}

.footer-section.newsletter button:hover {
    background-color: #e65b50;
}

.social-icons {
    margin-top: 15px;
}

.social-icons a {
    text-decoration: none;
    color: var(--text-color);
    margin-right: 15px;
    font-size: 1rem;
    transition: color 0.3s ease;
}

.social-icons a:hover {
    color: var(--footer-accent);
}

.footer-bottom {
    text-align: center;
    margin-top: 30px;
    border-top: 1px solid #555;
    padding-top: 15px;
    font-size: 0.85rem;
}

/* Responsive Footer */
@media (max-width: 768px) {
    .footer-container {
        flex-direction: column;
        align-items: center;
    }

    .footer-section {
        text-align: center;
    }

    .footer-section.newsletter form {
        flex-direction: column;
    }

    .footer-section.newsletter input,
    .footer-section.newsletter button {
        width: 100%;
    }

    .social-icons {
        justify-content: center;
    }
}

@media (max-width: 480px) {
    .footer-section h3 {
        font-size: 1rem;
    }

    .footer-section p,
    .footer-section a {
        font-size: 0.85rem;
    }
}
</style>
</head>
<body>

<div class="container">
  <h2>My Cart</h2>

  <div class="table-wrapper">
    <table class="cart-table">
      <thead>
        <tr>
          <th>Product</th>
          <th>Price</th>
          <th>Quantity</th>
          <th>Subtotal</th>
          <th>Action</th>
        </tr>
      </thead>
      <tbody>
        <%
          if (session.getAttribute("user_id") == null) {
              out.println("<script>alert('Please login first!'); location='login.jsp';</script>");
              return;
          }

          int userId = (Integer) session.getAttribute("user_id");
          double total = 0;

          try {
              Class.forName("com.mysql.cj.jdbc.Driver");
              Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/ecomdb", "root", "sahil2804");

              String sql = "SELECT p.name, p.price, ci.quantity, (p.price * ci.quantity) AS subtotal, ci.id AS cartItemId " +
                           "FROM cart_items ci " +
                           "JOIN carts c ON ci.cart_id = c.id " +
                           "JOIN products p ON ci.product_id = p.id " +
                           "WHERE c.user_id = ?";
              PreparedStatement ps = conn.prepareStatement(sql);
              ps.setInt(1, userId);
              ResultSet rs = ps.executeQuery();

              boolean hasItems = false;
              while (rs.next()) {
                  hasItems = true;
                  total += rs.getDouble("subtotal");
        %>
        <tr>
          <td><%= rs.getString("name") %></td>
          <td>Rs.<%= rs.getDouble("price") %></td>
          <td><%= rs.getInt("quantity") %></td>
          <td>Rs.<%= rs.getDouble("subtotal") %></td>
          <td>
            <form action="RemoveCartItem.jsp" method="post" style="display:inline;">
              <input type="hidden" name="cartItemId" value="<%= rs.getInt("cartItemId") %>">
              <button type="submit" class="btn remove-btn">Remove</button>
            </form>
          </td>
        </tr>
        <%
              }
              if (!hasItems) {
        %>
        <tr><td colspan="5">Your cart is empty!</td></tr>
        <%
              }
              conn.close();
          } catch (Exception e) {
              out.print("Error: " + e.getMessage());
          }
        %>
      </tbody>
    </table>
  </div>

  <%
    if (total > 0) {
  %>
  <div class="total">Total: Rs.<%= total %></div>
  <form action="OrderConfirmation.jsp" method="post" style="text-align:center;">
    <input type="hidden" name="total" value="<%= total %>">
    <button type="submit" class="btn checkout-btn">Proceed to Checkout</button>
  </form>
  <%
    }
  %>
</div>

<!-- Footer -->
<footer class="footer">
    <div class="footer-container">
        <!-- About Section -->
        <div class="footer-section about">
            <h3>About SMART</h3>
            <p>SMART is your go-to platform for a seamless shopping experience. We offer high-quality products at the best prices with exceptional customer service.</p>
        </div>

        <!-- Quick Links -->
        <div class="footer-section links">
            <h3>Quick Links</h3>
            <ul>
                <li><a href="#">Home</a></li>
                <li><a href="#">Shop</a></li>
                <li><a href="#">About Us</a></li>
                <li><a href="#">Contact</a></li>
                <li><a href="#">FAQ</a></li>
            </ul>
        </div>

        <!-- Contact Info -->
        <div class="footer-section contact">
            <h3>Contact Us</h3>
            <p>Email: support@smart.com</p>
            <p>Phone: +1 234 567 890</p>
            <p>Address: 123 Market Street, City, Country</p>
        </div>

        <!-- Newsletter Subscription -->
        <div class="footer-section newsletter">
            <h3>Subscribe</h3>
            <p>Stay updated with our latest offers and products.</p>
            <form action="#">
                <input type="email" placeholder="Enter your email" required />
                <button type="submit">Subscribe</button>
            </form>
            <div class="social-icons">
                <a href="#" title="Facebook">FB</a>
                <a href="#" title="Twitter">TW</a>
                <a href="#" title="Instagram">IG</a>
                <a href="#" title="LinkedIn">LI</a>
            </div>
        </div>
    </div>

    <div class="footer-bottom">
        <p>&copy; 2025 SMART. All rights reserved.</p>
    </div>
</footer>
</body>
</html>

