
package com.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    private static Connection con = null;

    public static Connection getConnection() {

        try {

            Class.forName("oracle.jdbc.driver.OracleDriver");

            String dbUser = System.getenv("DB_USER");
            String dbPassword = System.getenv("DB_PASSWORD");

            if (dbUser == null || dbUser.isBlank() || dbPassword == null || dbPassword.isBlank()) {
                throw new IllegalStateException("DB_USER and DB_PASSWORD environment variables must be set.");
            }

            con = DriverManager.getConnection(
                "jdbc:oracle:thin:@localhost:1521/FREE",
                dbUser,
                dbPassword
            );

        } catch (Exception e) {

            e.printStackTrace();

        }

        return con;
    }
}
