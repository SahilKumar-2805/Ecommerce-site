/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dB;
import java.sql.*;
/**
 *
 * @author sahil
 */
public class DBCONNECT {
    public static final String url = "jdbc:mysql://localhost:3306/ecomdb";
    public static final String user = "root";
    public static final String password = "sahil2804#";
    
    public static Connection getConnection(){
        Connection con=null;
        try{
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(url, user, password);
        }
        catch(Exception e){
            System.out.println("Error: " + e);

        }
        return con;
    }
}
