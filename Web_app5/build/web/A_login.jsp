<%@page import="java.sql.*" %>
<%@page import="dB.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <style>
            /* General reset */
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

/* Main container */
.container {
    display: flex;
    min-height: 100vh;
    width: 100%;
    background: #f0f2f5;
}

/* Left side with the form */
.left-side {
    flex: 1;
    display: flex;
    justify-content: center;
    align-items: center;
    background: #f0f2f5;
}

/* Form styling */
.form-container {
    width: 90%;
    max-width: 400px;
    padding: 30px;
    background: white;
    border-radius: 12px;
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
}

.form-container h1 {
    text-align: center;
    margin-bottom: 25px;
    color: #333;
}

.form-container form {
    display: flex;
    flex-direction: column;
}

.form-container label {
    margin-bottom: 8px;
    color: #555;
    font-size: 14px;
}

.form-container input[type="text"],
.form-container input[type="password"] {
    padding: 12px 15px;
    margin-bottom: 20px;
    border: 1px solid #ccc;
    border-radius: 8px;
    font-size: 16px;
    outline: none;
    transition: border-color 0.3s ease, box-shadow 0.3s ease;
}

.form-container input[type="text"]:focus,
.form-container input[type="password"]:focus {
    border-color: #3a7bd5;
    box-shadow: 0 0 8px rgba(58, 123, 213, 0.3);
}

.form-container input[type="submit"] {
    padding: 12px;
    background: linear-gradient(135deg, #3a7bd5, #00d2ff);
    border: none;
    border-radius: 8px;
    color: white;
    font-size: 16px;
    cursor: pointer;
    transition: background 0.3s ease, transform 0.2s ease;
}

.form-container input[type="submit"]:hover {
    background: linear-gradient(135deg, #246bb2, #00b8e6);
    transform: scale(1.05);
}

/* Right side with image */
.right-side {
    flex: 1;
    overflow: hidden;
}

.right-side img {
    width: 100%;
    height: 100%;
    object-fit: cover;
}

/* Responsive adjustments */
@media (max-width: 900px) {
    .container {
        flex-direction: column;
    }

    .right-side {
        height: 300px;
    }
}

        </style>
    </head>
    <body>
        <div class="container">
    <div class="left-side" style="box-shadow: 10px 10px gray">
        <div class="form-container">
            <h1>Admin Login!</h1>
            <form action="" method="POST">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" placeholder="Enter your username" required>

                <label for="pass">Password:</label>
                <input type="password" id="pass" name="pass" placeholder="Enter password" required>

                <input type="submit" value="Login">
            </form>
        </div>
    </div>
    <div class="right-side">
        <img src="https://s3-alpha.figma.com/hub/file/5151598912/777c0905-f311-4954-aabb-fcf7b97a8619-cover.png" alt="Admin Image">
    </div>
</div>
    
    
            <%
                String name=request.getParameter("name");
                String pass=request.getParameter("pass");
                
                String url="jdbc:mysql://localhost:3306/ecomdb";
                String user="root";
                String password="sahil2804";
                
                PreparedStatement ps=null;
                Connection con=null;
                ResultSet rs=null;
                
                try{
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    con=DriverManager.getConnection(url,user,password);
                    boolean found=false;
                    String q2="select * from admin";
                    
                    ps=con.prepareStatement(q2);
                    rs=ps.executeQuery();
                    
                    while(rs.next()){
                        String n=rs.getString("name");
                        String p=rs.getString("password");
                        
                        if(name.equals(n) &&  pass.equals(p) ){
                        found=true;
                        break;
                }
                
                }
                    if(found){
                        response.sendRedirect("admin_dashboard.jsp");
                    }
                    else{
                        response.sendRedirect("A_login.jsp");
                    }
                    
                }
                catch(Exception e){
                    System.out.println(e);
                }
            %>
    </body>
</html>
