package servlet;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    public static Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("MySQL JDBC Driver not found.");
        }

        String url = "jdbc:mysql://localhost:3306/car_service_db?useSSL=false&serverTimezone=UTC";
        String user = "root";
        String password = "dodobaby@123"; // change to your real password

        return DriverManager.getConnection(url, user, password);
    }
}