package com.stylesphere.DBconfig;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConfig {

    private static final String URL = "jdbc:mysql://localhost:3306/stylesphere?useSSL=false&serverTimezone=UTC";
    private static final String USER = "root";
    private static final String PASSWORD = "";

    public static Connection getConnection() {
        Connection conn = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            System.out.println("Driver loaded ✅");

            conn = DriverManager.getConnection(URL, USER, PASSWORD);
            System.out.println("Database connected ✅");

        } catch (Exception e) {
            System.out.println("DB ERROR: " + e.getMessage());
            e.printStackTrace();
        }

        return conn;
    }
}
