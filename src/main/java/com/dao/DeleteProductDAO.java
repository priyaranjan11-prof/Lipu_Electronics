
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

import com.util.DBConnection;

public class DeleteProductDAO {

    public boolean deleteProduct(String pcode) {

        String query = "DELETE FROM PRODUCT WHERE PCODE=?";

        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                System.out.println("Database connection failed");
                return false;
            }

            try (PreparedStatement ps = con.prepareStatement(query)) {

                ps.setString(1, pcode);

                int rows = ps.executeUpdate();

                return rows > 0;
            }

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
