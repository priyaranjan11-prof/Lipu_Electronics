
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.bean.AdminBean;
import com.util.DBConnection;

public class AdminDAO {

    public boolean adminLogin(AdminBean ab) {

        String query =
            "SELECT * FROM ADMIN WHERE USERNAME=? AND PASSWORD=?";

        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                System.out.println("Database connection is NULL");
                return false;
            }

            System.out.println("Database connected successfully");
            System.out.println("Username received: " + ab.getUsername());

            try (PreparedStatement ps = con.prepareStatement(query)) {

                ps.setString(1, ab.getUsername().trim());
                ps.setString(2, ab.getPassword());

                try (ResultSet rs = ps.executeQuery()) {

                    if (rs.next()) {
                        System.out.println("Admin login successful");
                        return true;
                    } else {
                        System.out.println("No matching admin record found");
                        return false;
                    }
                }
            }

        } catch (Exception e) {
            System.out.println("Admin login database error:");
            e.printStackTrace();
            return false;
        }
    }
}
