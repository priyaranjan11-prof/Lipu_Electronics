
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.util.DBConnection;

public class CustomerProfileDAO {

    // Retrieve customer profile
    public String[] getCustomerProfile(String customerId) {

        String[] customer = null;

        String sql = "SELECT CUSTOMER_ID, NAME, MOBILE, EMAIL, "
                   + "ADDRESS, USERNAME FROM CUSTOMER "
                   + "WHERE CUSTOMER_ID = ?";

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, customerId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                customer = new String[6];

                customer[0] = rs.getString("CUSTOMER_ID");
                customer[1] = rs.getString("NAME");
                customer[2] = rs.getString("MOBILE");
                customer[3] = rs.getString("EMAIL");
                customer[4] = rs.getString("ADDRESS");
                customer[5] = rs.getString("USERNAME");
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return customer;
    }
}
