
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

import com.util.DBConnection;

public class EditCustomerProfileDAO {

    public boolean updateCustomerProfile(
            String customerId,
            String name,
            String mobile,
            String email,
            String address) {

        boolean status = false;

        String sql = "UPDATE CUSTOMER SET NAME = ?, MOBILE = ?, "
                   + "EMAIL = ?, ADDRESS = ? WHERE CUSTOMER_ID = ?";

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, name);
            ps.setString(2, mobile);
            ps.setString(3, email);
            ps.setString(4, address);
            ps.setString(5, customerId);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                status = true;
            }

            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
}
