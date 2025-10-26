<%@page import="java.sql.*" %>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body, html {
            height: 100%;
        }

        body {
            background: url('https://wallpapercave.com/wp/wp7566499.jpg') no-repeat center center fixed;
            background-size: cover;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .overlay {
            position: absolute;
            width: 100%;
            height: 100%;
            background-color: rgba(0,0,0,0.5);
            top: 0;
            left: 0;
            z-index: 1;
        }

        .form-container {
            position: relative;
            background: rgba(255, 255, 255, 0.2); /* Transparent white */
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.3);
            width: 100%;
            max-width: 400px;
            backdrop-filter: blur(10px); /* Optional: adds a frosted glass effect */
            z-index: 2;
        }

        .form-container h1 {
            text-align: center;
            margin-bottom: 20px;
            color: #fff;
        }

        .form-container label {
            display: block;
            margin-top: 15px;
            color: #ddd;
        }

        .form-container input[type="text"],
        .form-container input[type="number"],
        .form-container input[type="password"] {
            width: 100%;
            padding: 10px 15px;
            margin-top: 5px;
            border-radius: 8px;
            border: 1px solid rgba(255,255,255,0.5);
            background: rgba(255,255,255,0.1);
            color: #fff;
            font-size: 1rem;
        }

        .form-container input[type="text"]::placeholder,
        .form-container input[type="number"]::placeholder,
        .form-container input[type="password"]::placeholder {
            color: #ccc;
        }
        .form-container .radio-group {
            margin-top: 1px;
            color: #ddd;
            display: flex;
            gap: 8px;
        }

        .form-container .radio-group input {
            margin-right: 5px;
        }

        .form-container input[type="submit"] {
            width: 100%;
            padding: 12px;
            margin-top: 20px;
            border: none;
            border-radius: 8px;
            font-size: 1rem;
            cursor: pointer;
            background-color: #28a745;
            color: white;
            transition: background-color 0.3s ease;
        }

        .form-container input[type="submit"]:hover {
            background-color: #218838;
        }

        @media (max-width: 480px) {
            .form-container {
                padding: 20px;
            }
        }
    </style>
</head>
<body>
    <div class="overlay"></div>
    <div class="form-container">
        <h1>Register</h1>
        <form action="" method="POST">
            <label>Name:</label>
            <input type="text" name="name" placeholder="Alice" required>

            <label>Email:</label>
            <input type="text" name="email" placeholder="alice@example.com" required>

            <label>Mobile:</label>
            <input type="number" name="mobile" placeholder="9658753215" required>

            <label>Password:</label>
            <input type="password" name="pass" placeholder="Enter password" required>
            
            <label>Role:</label>
            <div class="radio-group">
                <label><input type="radio" name="role" value="user" required> User</label>
                <label><input type="radio" name="role" value="admin"> Admin</label>
            </div>

            <input type="submit" value="Register">
        </form>
    </div>
        <%
            
            String name=request.getParameter("name");
            String email=request.getParameter("email");
            String mobile=request.getParameter("mobile");
            String pass=request.getParameter("pass");
            String role = request.getParameter("role");
            
            String url="jdbc:mysql://localhost:3306/ecomdb";
            String user="root";
            String password="sahil2804";
            
            Connection con=null;
            PreparedStatement ps=null;
            
            try{
            Class.forName("com.mysql.cj.jdbc.Driver");
            con=DriverManager.getConnection(url,user,password);
            
            String tableName = "";
            if(role.equals("user")){
                    tableName = "users";
                    
                } else if(role.equals("admin")){
                    tableName = "admin";
                    
                }
             String q1 = "insert into " + tableName + " (name, email, mobile, password) values (?, ?, ?, ?)";
            ps=con.prepareStatement(q1);
            ps.setString(1,name);
            ps.setString(2,email);
            ps.setString(3,mobile);
            ps.setString(4,pass);
            
            int x=ps.executeUpdate();
            if(x>0){
                  response.sendRedirect("login.jsp");
            }
            else{
                 response.sendRedirect("Registration.jsp");
            }
           }
           catch(Exception e){
                System.out.println(e);
            }
            
        %>
    </body>
</html>
