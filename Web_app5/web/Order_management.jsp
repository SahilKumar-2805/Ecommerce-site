<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Order Management</title>

<style>
body {
  font-family: 'Segoe UI', sans-serif;
  background: #eef2f7;
  margin: 0;
  padding: 0;
}
.container {
  width: 95%;
  max-width: 1200px;
  margin: 40px auto;
  background: #fff;
  border-radius: 10px;
  box-shadow: 0 4px 15px rgba(0,0,0,0.1);
  padding: 25px;
}
h1 {
  text-align: center;
  color: #333;
  margin-bottom: 25px;
}
.filter-box {
  display: flex;
  flex-wrap: wrap;
  justify-content: center;
  gap: 10px;
  margin-bottom: 20px;
}
.filter-box input, .filter-box select {
  padding: 10px;
  border: 1px solid #ccc;
  border-radius: 8px;
  font-size: 1rem;
}
.table-wrapper {
  overflow-x: auto;
}
.order-table {
  width: 100%;
  border-collapse: collapse;
  border-radius: 10px;
  overflow: hidden;
  background: #fafafa;
}
.order-table th, .order-table td {
  padding: 12px;
  border-bottom: 1px solid #ddd;
  text-align: center;
}
.order-table th {
  background: #007bff;
  color: #fff;
  text-transform: uppercase;
  font-size: 0.9rem;
}
.order-table tr:hover {
  background: #f1f1f1;
}
.btn {
  padding: 6px 10px;
  border: none;
  border-radius: 6px;
  cursor: pointer;
  font-size: 0.9rem;
}
.update-btn {
  background: #28a745;
  color: #fff;
}
.update-btn:hover {
  background: #218838;
}
.view-btn {
  background: #17a2b8;
  color: #fff;
}
.view-btn:hover {
  background: #117a8b;
}
.assign-input {
  width: 120px;
  padding: 5px;
  border: 1px solid #ccc;
  border-radius: 6px;
}
.no-data {
  text-align: center;
  color: #777;
  padding: 20px;
}
@media (max-width: 768px) {
  .filter-box {
    flex-direction: column;
    align-items: center;
  }
  .order-table th, .order-table td {
    font-size: 0.85rem;
  }
}
</style>
</head>
<body>

<div class="container">
  <h1>Order Management</h1>

  <div class="filter-box">
    <input type="text" id="searchBox" placeholder="Search by user name or email..." onkeyup="filterOrders()">
    <select id="statusFilter" onchange="filterOrders()">
      <option value="">All Status</option>
      <option value="Pending">Pending</option>
      <option value="Processing">Processing</option>
      <option value="Shipped">Shipped</option>
      <option value="Delivered">Delivered</option>
      <option value="Cancelled">Cancelled</option>
    </select>
  </div>

  <div class="table-wrapper">
    <table class="order-table" id="orderTable">
      <thead>
        <tr>
          <th>Order ID</th>
          <th>User</th>
          <th>Total</th>
          <th>Status</th>
          <th>Date</th>
          <th>Assign Staff</th>
          <th>Actions</th>
        </tr>
      </thead>
      <tbody>
        <%
          try {
              Class.forName("com.mysql.cj.jdbc.Driver");
              Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/ecomdb", "root", "sahil2804");
              
              String sql = "SELECT o.id, o.total_amount, o.status, o.created_at, u.name, u.email FROM orders o JOIN users u ON o.user_id = u.id ORDER BY o.id DESC";
              PreparedStatement ps = conn.prepareStatement(sql);
              ResultSet rs = ps.executeQuery();
              
              boolean hasOrders = false;
              while (rs.next()) {
                hasOrders = true;
        %>
        <tr id="orderRow_<%= rs.getInt("id") %>">
          <td><%= rs.getInt("id") %></td>
          <td><%= rs.getString("name") %> (<%= rs.getString("email") %>)</td>
          <td>Rs.<%= rs.getBigDecimal("total_amount") %></td>
          <td>
            <select id="status_<%= rs.getInt("id") %>">
              <option value="Pending" <%= rs.getString("status").equals("Pending") ? "selected" : "" %>>Pending</option>
              <option value="Processing" <%= rs.getString("status").equals("Processing") ? "selected" : "" %>>Processing</option>
              <option value="Shipped" <%= rs.getString("status").equals("Shipped") ? "selected" : "" %>>Shipped</option>
              <option value="Delivered" <%= rs.getString("status").equals("Delivered") ? "selected" : "" %>>Delivered</option>
              <option value="Cancelled" <%= rs.getString("status").equals("Cancelled") ? "selected" : "" %>>Cancelled</option>
            </select>
            <button class="btn update-btn" onclick="updateStatus(<%= rs.getInt("id") %>)">Update</button>
          </td>
          <td><%= rs.getTimestamp("created_at") %></td>
          <td>
            <input type="text" id="staff_<%= rs.getInt("id") %>" placeholder="Staff name" class="assign-input">
            <button class="btn update-btn" onclick="assignStaff(<%= rs.getInt("id") %>)">Assign</button>
          </td>
          <td>
            <form method="get" action="OrderDetails.jsp" style="display:inline;">
              <input type="hidden" name="orderId" value="<%= rs.getInt("id") %>">
              <button type="submit" class="btn view-btn">Track</button>
            </form>
          </td>
        </tr>
        <%
              }
              if (!hasOrders) {
        %>
        <tr><td colspan="7" class="no-data">No orders found</td></tr>
        <%
              }
              conn.close();
          } catch(Exception e) {
              out.print("Error: " + e.getMessage());
              e.printStackTrace();
          }
        %>
      </tbody>
    </table>
  </div>
</div>

<script>
function filterOrders() {
  const search = document.getElementById("searchBox").value.toLowerCase();
  const status = document.getElementById("statusFilter").value.toLowerCase();
  const rows = document.querySelectorAll("#orderTable tbody tr");

  rows.forEach(row => {
    const user = row.cells[1].textContent.toLowerCase();
    const orderStatus = row.cells[3].textContent.toLowerCase();
    const matchesSearch = user.includes(search);
    const matchesStatus = status === "" || orderStatus.includes(status);
    row.style.display = (matchesSearch && matchesStatus) ? "" : "none";
  });
}

function updateStatus(orderId) {
  const status = document.getElementById("status_" + orderId).value;

  const xhr = new XMLHttpRequest();
  xhr.open("POST", "OrderController.jsp", true);
  xhr.setRequestHeader("Content-type", "application/x-www-form-urlencoded");
  xhr.onload = function() {
    if (xhr.status === 200) {
      alert("Order status updated successfully!");
      location.reload(); // reloads same page
    } else {
      alert("Error updating order status!");
    }
  };
  xhr.send("action=update&orderId=" + orderId + "&status=" + encodeURIComponent(status));
}

function assignStaff(orderId) {
  const staffName = document.getElementById("staff_" + orderId).value.trim();
  if (staffName === "") {
    alert("Please enter staff name");
    return;
  }

  const xhr = new XMLHttpRequest();
  xhr.open("POST", "OrderController.jsp", true);
  xhr.setRequestHeader("Content-type", "application/x-www-form-urlencoded");
  xhr.onload = function() {
    if (xhr.status === 200) {
      alert("Staff assigned successfully!");
      location.reload(); // reload same page
    } else {
      alert("Error assigning staff!");
    }
  };
  xhr.send("action=assign&orderId=" + orderId + "&staffName=" + encodeURIComponent(staffName));
}
</script>

</body>
</html>
