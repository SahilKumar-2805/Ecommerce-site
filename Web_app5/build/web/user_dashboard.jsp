<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>User Dashboard | SMART</title>

<style>
body {
  font-family: 'Poppins', sans-serif;
  margin: 0;
  background: #f5f7fa;
  color: #333;
}
/* Navbar */
.navbar {
  background: #2c3e50; /* Teal color */
  color: #fff;
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 12px 60px;
  flex-wrap: wrap;
  box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
  position: sticky;
  top: 0;
  z-index: 1000;
}

/* Left Section */
.nav-left {
  display: flex;
  align-items: center;
  gap: 25px;
}

.nav-left h2 {
  margin: 0;
  font-size: 1.8rem;
  color: #fff;
  font-weight: 700;
  letter-spacing: 1px;
  cursor: pointer;
  transition: transform 0.2s ease, color 0.3s ease;
}

.nav-left h2:hover {
  color: #e0f2f1;
  transform: scale(1.05);
}

.nav-left select {
  padding: 10px 14px;
  border-radius: 8px;
  border: none;
  background: #f8f9fa;
  font-size: 1rem;
  color: #333;
  cursor: pointer;
  transition: background 0.3s;
}

.nav-left select:hover {
  background: #e2e6ea;
}

/* Center Section */
.nav-center {
  flex: 1;
  display: flex;
  justify-content: center;
  align-items: center;
  min-width: 280px;
}

.nav-center form {
  display: flex;
  width: 70%;
  max-width: 500px;
  background: #fff;
  border-radius: 25px;
  overflow: hidden;
  box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
}

.nav-center input {
  flex: 1;
  padding: 10px 15px;
  border: none;
  font-size: 1rem;
  outline: none;
}

.nav-center button {
  padding: 10px 20px;
  border: none;
  background: #004d4d;
  color: #fff;
  font-weight: 500;
  cursor: pointer;
  transition: background 0.3s;
}

.nav-center button:hover {
  background: #006666;
}

/* Right Section */
.nav-right {
  display: flex;
  align-items: center;
  gap: 25px;
}

.nav-right a {
  color: #fff;
  text-decoration: none;
  font-weight: 600;
  font-size: 1rem;
  position: relative;
  transition: color 0.3s;
}

.nav-right a:hover {
  color: #e0f7fa;
}

.cart-badge {
  position: absolute;
  top: -8px;
  right: -10px;
  background: #ff4d4d;
  color: #fff;
  font-size: 0.75rem;
  padding: 3px 6px;
  border-radius: 50%;
}

/* Responsive Design */
@media (max-width: 992px) {
  .navbar {
    flex-direction: column;
    align-items: flex-start;
    padding: 15px 25px;
  }

  .nav-center {
    width: 100%;
    margin: 10px 0;
  }

  .nav-center form {
    width: 100%;
  }

  .nav-right {
    width: 100%;
    justify-content: flex-end;
  }
}


/* Products Grid */
.products-container {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
  gap: 25px;
  padding: 30px;
}
.product-card {
  background: #fff;
  border-radius: 10px;
  box-shadow: 0 4px 10px rgba(0,0,0,0.1);
  padding: 15px;
  text-align: center;
  transition: transform 0.2s ease, box-shadow 0.2s ease;
}
.product-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 6px 15px rgba(0,0,0,0.15);
}
.product-card img {
  width: 100%;
  height: 180px;
  object-fit: cover;
  border-radius: 8px;
}
.product-name {
  font-weight: 600;
  font-size: 1.1rem;
  margin: 10px 0 5px;
}
.product-price {
  color: #28a745;
  font-size: 1rem;
  font-weight: 500;
}
.rating {
  color: #ffc107;
  margin: 5px 0;
}
.btn {
  display: inline-block;
  padding: 8px 12px;
  margin: 5px;
  border: none;
  border-radius: 6px;
  cursor: pointer;
  font-size: 0.9rem;
}
.cart-btn {
  background: #0d6efd;
  color: #fff;
}
.buy-btn {
  background: #28a745;
  color: #fff;
}
.btn:hover {
  opacity: 0.9;
}

/* Footer */
.footer {
    background:#2c3e50;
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

<!-- Navbar -->
<div class="navbar">
  <div class="nav-left">
    <h2 onclick="location.href='user_dashboard.jsp'">SMART</h2>
    <form method="get" style="margin:0;">
      <select name="category" onchange="this.form.submit()">
        <option value="">All Categories</option>
        <%
          try {
              Class.forName("com.mysql.cj.jdbc.Driver");
              Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/ecomdb","root","sahil2804");
              Statement st = conn.createStatement();
              ResultSet catRs = st.executeQuery("SELECT * FROM categories");
              while(catRs.next()) {
        %>
              <option value="<%= catRs.getInt("id") %>" <%= request.getParameter("category") != null && request.getParameter("category").equals(String.valueOf(catRs.getInt("id"))) ? "selected" : "" %>>
                <%= catRs.getString("name") %>
              </option>
        <%
              }
              conn.close();
          } catch(Exception e) { out.print("Error: " + e.getMessage());
    e.printStackTrace();
}
        %>
      </select>
    </form>
  </div>

  <div class="nav-center">
    <form method="get" action="user_dashboard.jsp" style="display:flex;">
      <input type="text" name="search" placeholder="Search products..." value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>">
      <button type="submit">Search</button>
    </form>
  </div>

  <div class="nav-right">
    <a href="cart.jsp"> Cart <span class="cart-badge">3</span></a>
    <a href="profile.jsp"> Profile</a>
  </div>
</div>

<!-- Product Listing -->
<div class="products-container">
<%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/ecomdb","root","sahil2804");

    String search = request.getParameter("search");
    String category = request.getParameter("category");

    String sql = "SELECT p.id, p.name, p.description, p.price, i.image_url FROM products p LEFT JOIN product_images i ON p.id = i.product_id";
    if (search != null && !search.isEmpty()) {
        sql += " WHERE p.name LIKE ?";
    } else if (category != null && !category.isEmpty()) {
        sql += " WHERE p.category_id = ?";
    }

    PreparedStatement ps = conn.prepareStatement(sql);
    if (search != null && !search.isEmpty()) {
        ps.setString(1, "%" + search + "%");
    } else if (category != null && !category.isEmpty()) {
        ps.setInt(1, Integer.parseInt(category));
    }

    ResultSet rs = ps.executeQuery();
    boolean hasProducts = false;
    while (rs.next()) {
        hasProducts = true;
%>
  <div class="product-card">
    <img src="<%= rs.getString("image_url") != null ? rs.getString("image_url") : "default.jpg" %>" alt="Product Image">
    <div class="product-name"><%= rs.getString("name") %></div>
    <div class="rating"></div>
    <div class="product-price">&#8377; <%= rs.getDouble("price") %></div>
    <form method="post" action="UserActionController.jsp" style="margin-top:10px;">
      <input type="hidden" name="product_id" value="<%= rs.getInt("id") %>">
      <button type="submit" name="action" value="addToCart" class="btn cart-btn">Add to Cart</button>
      <button type="submit" name="action" value="buyNow" class="btn buy-btn">Buy Now</button>
    </form>
  </div>
<%
    }
    if (!hasProducts) {
%>
  <p style="text-align:center;width:100%;">No products found.</p>
<%
    }
    conn.close();
} catch(Exception ee) 
{
    out.print("Error: " + ee.getMessage());
    ee.printStackTrace();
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
