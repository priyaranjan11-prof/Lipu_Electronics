
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

import com.util.DBConnection;

public class DeleteCustomerDAO {

    public boolean deleteCustomer(String customerId) {

        String sql = "DELETE FROM CUSTOMER WHERE CUSTOMER_ID = ?";

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, customerId);

            int rows = ps.executeUpdate();

            ps.close();
            con.close();

            return rows > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
