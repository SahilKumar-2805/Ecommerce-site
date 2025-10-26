<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>

<%
String action = request.getParameter("action");
String userIdStr = request.getParameter("userId");

if (action != null && "delete".equals(action) && userIdStr != null) {
    int userId = Integer.parseInt(userIdStr);

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/ecomdb", "root", "sahil2804");

        PreparedStatement ps = conn.prepareStatement("DELETE FROM users WHERE id = ?");
        ps.setInt(1, userId);
        ps.executeUpdate();

        conn.close();
        response.sendRedirect("User_management.jsp");
    } catch (Exception e) {
        out.print("Error: " + e.getMessage());
        e.printStackTrace();
    }
}
%>
