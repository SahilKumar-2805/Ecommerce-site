<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Login | SMART</title>
<style>
/* Keep your existing CSS exactly as is */
* { margin: 0; padding: 0; box-sizing: border-box; } body { font-family: 'Montserrat', sans-serif; min-height: 100vh; display: flex; } .left-side { width: 50%; height: 100vh; background: url('https://media.istockphoto.com/id/1249219777/photo/shopping-online-concept-parcel-or-paper-cartons-with-a-shopping-cart-logo-in-a-trolley-on-a.jpg?s=612x612&w=0&k=20&c=EWKEahyVLY8iAHyirCCDESHRGW37lqUJ7In0SssNSLE=') no-repeat center center; background-size: cover; } .right-side { width: 50%; display: flex; justify-content: center; align-items: center; background-color: #2c3e50; } .login-box { background: #ffffff; border-radius: 15px; box-shadow: 0 4px 15px rgba(0,0,0,0.1); padding: 40px; width: 100%; max-width: 350px; } .login-box h2 { text-align: center; margin-bottom: 20px; color: #333; } .input-group { position: relative; margin-bottom: 20px; } .input-group .icon { position: absolute; left: 10px; top: 50%; transform: translateY(-50%); width: 20px; height: 20px; opacity: 0.5; } .input-group input { width: 100%; padding: 12px 15px 12px 40px; border-radius: 8px; border: 1px solid #ccc; font-size: 1rem; outline: none; transition: border-color 0.3s ease, box-shadow 0.3s ease; } .input-group input:focus { border-color: #007bff; box-shadow: 0 0 5px rgba(0,123,255,0.3); } .input-group .toggle-icon { position: absolute; right: 10px; top: 50%; transform: translateY(-50%); width: 20px; height: 20px; cursor: pointer; opacity: 0.6; } .form-container .radio-group { margin-top: 1px; color: #ddd; display: flex; gap: 8px; } .form-container .radio-group input { margin-right: 5px; } .login-btn { width: 100%; padding: 12px; background-color: #007bff; color: #ffffff; border: none; border-radius: 8px; font-size: 1rem; font-weight: bold; cursor: pointer; transition: background-color 0.3s ease, transform 0.2s ease; } .login-btn:hover { background-color: #0056b3; transform: scale(1.05); } .extra { text-align: center; margin-top: 20px; } .extra p { font-size: 0.9rem; color: #666; } .extra a { color: #007bff; text-decoration: none; font-weight: 500; } .extra a:hover { text-decoration: underline; } /* Responsive */ @media (max-width: 768px) { body { flex-direction: column; } .left-side, .right-side { width: 100%; height: 50vh; } } @media (max-width: 480px) { .login-box { padding: 20px; } }
</style>
</head>
<body>
<div class="left-side"></div>
<div class="right-side">
    <div class="login-box">
        <h2>Login</h2>
        <form action="login.jsp" method="post">
            <div class="input-group">
                <img class="icon" src="https://img.icons8.com/ios-filled/50/000000/user.png" alt="User Icon" />
                <input type="text" name="name" placeholder="John Doe" required />
            </div>

            <div class="input-group">
                <img class="icon" src="https://img.icons8.com/ios-filled/50/000000/key.png" alt="Password Icon" />
                <input type="password" name="pass" placeholder="********" required />
            </div>

            <label>Role:</label>
            <div class="radio-group">
                <label><input type="radio" name="role" value="user" required> User</label>
                <label><input type="radio" name="role" value="admin"> Admin</label>
            </div>

            <button type="submit" class="login-btn">LOGIN</button>

            <div class="extra">
                <p>Don't have an account? <a href="Registration.jsp">Register here</a></p>
            </div>
        </form>
    </div>
</div>

<%
String url="jdbc:mysql://localhost:3306/ecomdb";
String user="root";
String password="sahil2804";

Connection con=null;
PreparedStatement ps=null;
ResultSet rs=null;
String name=request.getParameter("name");
String pass=request.getParameter("pass");
String role = request.getParameter("role");

if(name != null && pass != null && role != null) {
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con=DriverManager.getConnection(url,user,password);
        
        String tableName = "";
        String redirectPage = "";
        if(role.equals("user")) {
            tableName = "users";
            redirectPage = "user_dashboard.jsp";
        } else if(role.equals("admin")) {
            tableName = "admin";
            redirectPage = "admin_dashboard.jsp";
        }

        String query = "SELECT * FROM " + tableName + " WHERE name=? AND password=?";
        ps = con.prepareStatement(query);
        ps.setString(1, name);
        ps.setString(2, pass);
        rs = ps.executeQuery();

        if(rs.next()) {
            // ? Store user details in session
            session.setAttribute("user_id", rs.getInt("id"));
            session.setAttribute("user_name", rs.getString("name"));
            session.setAttribute("role", role);
            response.sendRedirect(redirectPage);
        } else {
            out.println("<script>alert('Invalid credentials');window.location='login.jsp';</script>");
        }
    } catch(Exception e) {
        e.printStackTrace();
        out.println("<script>alert('Database error');</script>");
    } finally {
        try { if(rs!=null) rs.close(); if(ps!=null) ps.close(); if(con!=null) con.close(); } catch(Exception ex){}
    }
}
%>
</body>
</html>
