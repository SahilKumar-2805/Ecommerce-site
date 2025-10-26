<%@page import="java.sql.*, java.util.*"%>
<%@page contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<title>Product Management</title>
<style>
body { font-family: 'Poppins', sans-serif; background: #f4f6f9; color: #333; margin: 0; padding: 0; }

.container { width: 90%; margin: 30px auto; }
h2 { text-align: center; color: #444; }

.add-btn {
    background-color: #4a6cf7;
    color: white;
    border: none;
    padding: 10px 20px;
    border-radius: 8px;
    font-size: 16px;
    cursor: pointer;
    margin-bottom: 20px;
}
.add-btn:hover { background-color: #3956d0; }

table {
    width: 100%;
    border-collapse: collapse;
    background: white;
    box-shadow: 0 3px 6px rgba(0,0,0,0.1);
}
th, td {
    padding: 12px;
    border-bottom: 1px solid #ddd;
    text-align: center;
}
th {
    background-color: #4a6cf7;
    color: white;
}
.action-btn {
    padding: 6px 12px;
    border: none;
    border-radius: 5px;
    cursor: pointer;
}
.update-btn { background-color: #00b894; color: white; }
.delete-btn { background-color: #d63031; color: white; }
.action-btn:hover { opacity: 0.8; }

.modal {
    display: none;
    position: fixed;
    top: 0; left: 0;
    width: 100%; height: 100%;
    background: rgba(0,0,0,0.5);
    justify-content: center;
    align-items: center;
}
.modal-content {
    background: white;
    border-radius: 10px;
    width: 90%;
    max-width: 400px;
    padding: 20px;
    animation: fadeIn 0.3s ease;
}
@keyframes fadeIn {
    from { opacity: 0; transform: translateY(-20px); }
    to { opacity: 1; transform: translateY(0); }
}
.close {
    float: right;
    cursor: pointer;
    font-size: 1.2rem;
}
input, textarea, select {
    width: 100%;
    padding: 8px;
    margin-bottom: 10px;
    border: 1px solid #ccc;
    border-radius: 6px;
}
button.save-btn {
    background-color: #4a6cf7;
    color: white;
    border: none;
    padding: 8px 15px;
    border-radius: 6px;
    cursor: pointer;
}
button.save-btn:hover { background-color: #3956d0; }
img { width: 60px; height: 60px; border-radius: 5px; object-fit: cover; }
</style>
</head>

<body>
<div class="container">
    <h2>Product Management</h2>
    <button class="add-btn" onclick="openModal()">+ Add Product</button>

    <table>
        <thead>
            <tr>
                <th>ID</th><th>Image</th><th>Name</th><th>Description</th><th>Price</th><th>Category</th><th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <%
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/ecomdb","root","sahil2804");
                    String query = "SELECT p.id, p.name, p.description, p.price, c.name AS category_name, i.image_url " +
                                   "FROM products p " +
                                   "JOIN categories c ON p.category_id = c.id " +
                                   "LEFT JOIN product_images i ON p.id = i.product_id";
                    PreparedStatement ps = conn.prepareStatement(query);
                    ResultSet rs = ps.executeQuery();
                    while(rs.next()) {
            %>
            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><img src="<%= rs.getString("image_url") != null ? rs.getString("image_url") : "https://via.placeholder.com/60" %>" alt="Product"></td>
                <td><%= rs.getString("name") %></td>
                <td><%= rs.getString("description") %></td>
                <td><%= rs.getDouble("price") %></td>
                <td><%= rs.getString("category_name") %></td>
                <td>
                    <button class="action-btn update-btn" onclick="openModal(<%= rs.getInt("id") %>, '<%= rs.getString("name").replace("'", "\\'") %>', '<%= rs.getString("description").replace("'", "\\'") %>', <%= rs.getDouble("price") %>, '<%= rs.getString("image_url") != null ? rs.getString("image_url").replace("'", "\\'") : "" %>')">Update</button>
                    <button class="action-btn delete-btn" onclick="deleteProduct(<%= rs.getInt("id") %>)">Delete</button>
                </td>
            </tr>
            <%
                    }
                    conn.close();
                } catch(Exception e) { out.println("<tr><td colspan='7'>Error: "+ e.getMessage() +"</td></tr>"); }
            %>
        </tbody>
    </table>
</div>

<!-- Modal for Add/Update -->
<div class="modal" id="productModal">
    <div class="modal-content">
        <span class="close" onclick="closeModal()">&times;</span>
        <h3 id="modalTitle">Add Product</h3>
        <form id="productForm" method="post" action="ProductController.jsp">
            <input type="hidden" name="id" id="productId">
            <input type="text" name="name" id="name" placeholder="Product Name" required>
            <textarea name="description" id="description" placeholder="Description" required></textarea>
            <input type="number" name="price" id="price" placeholder="Price" step="0.01" required>
            <input type="text" name="image_url" id="image_url" placeholder="Image URL" required>
            <select name="category_id" id="category_id" required>
                <option value="">Select Category</option>
                <%
                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/ecomdb","root","sahil2804");
                        PreparedStatement ps = conn.prepareStatement("SELECT id, name FROM categories");
                        ResultSet rs = ps.executeQuery();
                        while(rs.next()){
                %>
                    <option value="<%= rs.getInt("id") %>"><%= rs.getString("name") %></option>
                <%
                        }
                        conn.close();
                    } catch(Exception e) { out.println("<option>Error loading categories</option>"); }
                %>
            </select>
            <button type="submit" class="save-btn">Save</button>
        </form>
    </div>
</div>

<script>
function openModal(id, name, description, price, imageUrl) {
    document.getElementById('productModal').style.display = 'flex';
    document.getElementById('productId').value = id || '';
    document.getElementById('name').value = name || '';
    document.getElementById('description').value = description || '';
    document.getElementById('price').value = price || '';
    document.getElementById('image_url').value = imageUrl || '';
    document.getElementById('modalTitle').innerText = id ? "Update Product" : "Add Product";
}
function closeModal() {
    document.getElementById('productModal').style.display = 'none';
}
function deleteProduct(id) {
    if(confirm("Are you sure you want to delete this product?")) {
        window.location.href = "ProductController.jsp?action=delete&id=" + id;
    }
}
</script>
</body>
</html>
