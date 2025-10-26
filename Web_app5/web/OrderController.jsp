<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>

<%
String action = request.getParameter("action");
int orderId = Integer.parseInt(request.getParameter("orderId"));

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/ecomdb", "root", "sahil2804");

    if ("update".equals(action)) {
        String status = request.getParameter("status");
        PreparedStatement ps = conn.prepareStatement("UPDATE orders SET status=? WHERE id=?");
        ps.setString(1, status);
        ps.setInt(2, orderId);
        ps.executeUpdate();
    } else if ("assign".equals(action)) {
        String staffName = request.getParameter("staffName");
        PreparedStatement ps = conn.prepareStatement("UPDATE orders SET status=CONCAT(status, ' | Assigned to ', ?) WHERE id=?");
        ps.setString(1, staffName);
        ps.setInt(2, orderId);
        ps.executeUpdate();
    }

    conn.close();
    response.sendRedirect("Order_management.jsp");
} catch (Exception e) {
    out.print("Error: " + e.getMessage());
    e.printStackTrace();
}
%>

