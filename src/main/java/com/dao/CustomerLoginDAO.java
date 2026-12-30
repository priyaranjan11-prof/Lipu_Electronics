
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.bean.CustomerBean;
import com.util.DBConnection;

public class CustomerLoginDAO {

    public CustomerBean loginCustomer(String username, String password) {

        CustomerBean cb = null;

        String query = "SELECT * FROM CUSTOMER WHERE USERNAME=? AND PASSWORD=?";

        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                System.out.println("Database connection failed");
                return null;
            }

            try (PreparedStatement ps = con.prepareStatement(query)) {

                ps.setString(1, username);
                ps.setString(2, password);

                try (ResultSet rs = ps.executeQuery()) {

                    if (rs.next()) {

                        cb = new CustomerBean();

                        cb.setCustomerId(rs.getString("CUSTOMER_ID"));
                        cb.setUsername(rs.getString("USERNAME"));
                        cb.setPassword(rs.getString("PASSWORD"));
                        cb.setName(rs.getString("NAME"));
                        cb.setMobile(rs.getString("MOBILE"));
                        cb.setEmail(rs.getString("EMAIL"));
                        cb.setAddress(rs.getString("ADDRESS"));
                        cb.setAadhaar(rs.getString("AADHAAR"));
                        cb.setPan(rs.getString("PAN"));

                        System.out.println("Customer login successful");
                    } else {
                        System.out.println("Invalid username or password");
                    }
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return cb;
    }
}
