package com.carriere.config;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Db {
    private static final String URL = "jdbc:oracle:thin:@localhost:1521:EE";
    private static final String USER = "gold";
    private static final String PASSWORD = "gold";

    public static Connection getConnection() throws SQLException {
        try {
            Class.forName("oracle.jdbc.OracleDriver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("Driver Oracle introuvable", e);
        }
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}
