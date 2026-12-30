
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.bean.CustomerBean;
import com.util.DBConnection;

public class CustomerRegisterDAO {

    public boolean registerCustomer(CustomerBean cb) {

        String idQuery =
            "SELECT NVL(MAX(TO_NUMBER(SUBSTR(CUSTOMER_ID, 2))), 100) + 1 " +
            "FROM CUSTOMER " +
            "WHERE REGEXP_LIKE(CUSTOMER_ID, '^L[0-9]+$')";

        String insertQuery =
            "INSERT INTO CUSTOMER " +
            "(CUSTOMER_ID, USERNAME, PASSWORD, NAME, DOB, MOBILE, EMAIL, ADDRESS, AADHAAR, PAN) " +
            "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                System.out.println("Database connection failed");
                return false;
            }

            String customerId = null;

            try (PreparedStatement ps = con.prepareStatement(idQuery);
                 ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    customerId = "L" + rs.getInt(1);
                }
            }

            try (PreparedStatement ps = con.prepareStatement(insertQuery)) {

                ps.setString(1, customerId);
                ps.setString(2, cb.getUsername());
                ps.setString(3, cb.getPassword());
                ps.setString(4, cb.getName());

                // Convert HTML date into SQL date
                ps.setDate(5, java.sql.Date.valueOf(cb.getDob()));

                ps.setString(6, cb.getMobile());
                ps.setString(7, cb.getEmail());
                ps.setString(8, cb.getAddress());
                ps.setString(9, cb.getAadhaar());
                ps.setString(10, cb.getPan());

                int rows = ps.executeUpdate();

                return rows > 0;
            }

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
