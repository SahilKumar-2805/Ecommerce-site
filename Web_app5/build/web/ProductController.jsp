<%@page import="java.sql.*"%>
<%@page contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>

<%
String action = request.getParameter("action");
String url = "jdbc:mysql://localhost:3306/ecomdb";
String user = "root";
String pass = "sahil2804";

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(url, user, pass);

    if("delete".equals(action)) {
        int id = Integer.parseInt(request.getParameter("id"));
        PreparedStatement ps = con.prepareStatement("DELETE FROM products WHERE id=?");
        ps.setInt(1, id);
        ps.executeUpdate();
    } else {
        String id = request.getParameter("id");
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        double price = Double.parseDouble(request.getParameter("price"));
        String image_url = request.getParameter("image_url");
        int category_id = Integer.parseInt(request.getParameter("category_id"));

        if(id == null || id.isEmpty()) {
            // Add new
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO products (name, description, price, category_id) VALUES (?, ?, ?, ?)",
                Statement.RETURN_GENERATED_KEYS);
            ps.setString(1, name);
            ps.setString(2, description);
            ps.setDouble(3, price);
            ps.setInt(4, category_id);
            ps.executeUpdate();
            ResultSet keys = ps.getGeneratedKeys();
            int newId = 0;
            if(keys.next()) newId = keys.getInt(1);
            PreparedStatement imgPs = con.prepareStatement("INSERT INTO product_images (product_id, image_url) VALUES (?, ?)");
            imgPs.setInt(1, newId);
            imgPs.setString(2, image_url);
            imgPs.executeUpdate();
        } else {
            // Update
            PreparedStatement ps = con.prepareStatement(
                "UPDATE products SET name=?, description=?, price=?, category_id=? WHERE id=?");
            ps.setString(1, name);
            ps.setString(2, description);
            ps.setDouble(3, price);
            ps.setInt(4, category_id);
            ps.setInt(5, Integer.parseInt(id));
            ps.executeUpdate();

            PreparedStatement imgPs = con.prepareStatement(
                "UPDATE product_images SET image_url=? WHERE product_id=?");
            imgPs.setString(1, image_url);
            imgPs.setInt(2, Integer.parseInt(id));
            imgPs.executeUpdate();
        }
    }
    con.close();
    // response.sendRedirect("admin_dashboard.jsp");
} catch(Exception e) {
    out.print("Error: " + e.getMessage());
    e.printStackTrace();
}
%>
