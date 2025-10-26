<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>User Management</title>

<style>
body {
  background: #f2f5f9;
  font-family: 'Segoe UI', sans-serif;
  margin: 0;
  padding: 0;
}
.container {
  background: #fff;
  width: 90%;
  max-width: 1000px;
  margin: 40px auto;
  border-radius: 10px;
  box-shadow: 0 4px 20px rgba(0,0,0,0.1);
  padding: 30px;
}
h1 {
  text-align: center;
  color: #333;
  margin-bottom: 20px;
}
.search-box {
  text-align: center;
  margin-bottom: 20px;
}
.search-box input {
  padding: 10px;
  width: 280px;
  border: 1px solid #ccc;
  border-radius: 8px;
  font-size: 1rem;
}
.search-box input:focus {
  border-color: #007bff;
  outline: none;
}
.table-wrapper {
  overflow-x: auto;
}
.user-table {
  width: 100%;
  border-collapse: collapse;
  background: #fafafa;
  border-radius: 10px;
  overflow: hidden;
}
.user-table th, .user-table td {
  padding: 12px;
  border-bottom: 1px solid #ddd;
  text-align: center;
}
.user-table th {
  background: #007bff;
  color: #fff;
  text-transform: uppercase;
  font-size: 0.9rem;
}
.user-table tr:hover {
  background: #f1f1f1;
}
.btn {
  padding: 6px 12px;
  border: none;
  border-radius: 6px;
  cursor: pointer;
}
.delete-btn {
  background: #dc3545;
  color: white;
}
.delete-btn:hover {
  background: #b02a37;
}
.no-data {
  text-align: center;
  color: #888;
  padding: 20px;
}
</style>
</head>
<body>

<div class="container">
  <h1>User Management</h1>

  <div class="search-box">
    <input type="text" id="searchBox" placeholder="Search by name or email..." onkeyup="filterUsers()">
  </div>

  <div class="table-wrapper">
    <table class="user-table" id="userTable">
      <thead>
        <tr>
          <th>ID</th>
          <th>User Name</th>
          <th>Email</th>
          <th>Action</th>
        </tr>
      </thead>
      <tbody>
        <%
          try {
              Class.forName("com.mysql.cj.jdbc.Driver");
              Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/ecomdb", "root", "sahil2804");

              Statement st = conn.createStatement();
              ResultSet rs = st.executeQuery("SELECT id, name, email FROM users ORDER BY id DESC");

              boolean hasUsers = false;
              while(rs.next()) {
                  hasUsers = true;
        %>
        <tr>
          <td><%= rs.getInt("id") %></td>
          <td><%= rs.getString("name") %></td>
          <td><%= rs.getString("email") %></td>
          <td>
            <form method="post" action="UserController.jsp" onsubmit="return confirm('Are you sure you want to delete this user?');" style="display:inline;">
              <input type="hidden" name="action" value="delete">
              <input type="hidden" name="userId" value="<%= rs.getInt("id") %>">
              <button type="submit" class="btn delete-btn">Delete</button>
            </form>
          </td>
        </tr>
        <%
              }
              if (!hasUsers) {
        %>
        <tr><td colspan="4" class="no-data">No users found</td></tr>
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
function filterUsers() {
  const input = document.getElementById("searchBox").value.toLowerCase();
  const rows = document.querySelectorAll("#userTable tbody tr");

  rows.forEach(row => {
    const name = row.cells[1].textContent.toLowerCase();
    const email = row.cells[2].textContent.toLowerCase();
    row.style.display = (name.includes(input) || email.includes(input)) ? "" : "none";
  });
}
</script>

</body>
</html>
