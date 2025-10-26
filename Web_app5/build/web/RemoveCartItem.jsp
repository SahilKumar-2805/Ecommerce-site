<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>

<%
if (session.getAttribute("user_id") == null) {
    out.println("<script>alert('Please login first!'); location='login.jsp';</script>");
    return;
}

int cartItemId = Integer.parseInt(request.getParameter("cartItemId"));

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/ecomdb","root","sahil2804");

    PreparedStatement ps = conn.prepareStatement("DELETE FROM cart_items WHERE id=?");
    ps.setInt(1, cartItemId);
    ps.executeUpdate();

    out.println("<script>alert('Item removed from cart.'); location='cart.jsp';</script>");
    conn.close();
} catch (Exception e) {
    out.print("Error: " + e.getMessage());
}
%>
