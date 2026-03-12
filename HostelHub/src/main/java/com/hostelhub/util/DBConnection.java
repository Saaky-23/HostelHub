package com.hostelhub.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    public static Connection getConnection() throws Exception {

        String url = "jdbc:mysql://localhost:3306/hostelhub";
        String user = "hostel";      // ← CHANGE HERE
        String pass = "1234";        // ← CHANGE HERE

        Class.forName("com.mysql.cj.jdbc.Driver");

        return DriverManager.getConnection(url, user, pass);
    }
}
