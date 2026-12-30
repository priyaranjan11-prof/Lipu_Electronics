
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.util.DBConnection;

public class ChangePasswordDAO {

    public boolean changePassword(
            String customerId,
            String currentPassword,
            String newPassword) {

        boolean status = false;

        String checkSql =
            "SELECT PASSWORD FROM CUSTOMER WHERE CUSTOMER_ID = ?";

        String updateSql =
            "UPDATE CUSTOMER SET PASSWORD = ? WHERE CUSTOMER_ID = ?";

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement checkPs =
                con.prepareStatement(checkSql);

            checkPs.setString(1, customerId);

            ResultSet rs = checkPs.executeQuery();

            if (rs.next()) {

                String dbPassword = rs.getString("PASSWORD");

                if (dbPassword != null &&
                    dbPassword.equals(currentPassword)) {

                    PreparedStatement updatePs =
                        con.prepareStatement(updateSql);

                    updatePs.setString(1, newPassword);
                    updatePs.setString(2, customerId);

                    int rows = updatePs.executeUpdate();

                    if (rows > 0) {
                        status = true;
                    }

                    updatePs.close();
                }
            }

            rs.close();
            checkPs.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
}
