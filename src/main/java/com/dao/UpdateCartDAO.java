
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.util.DBConnection;

public class UpdateCartDAO {

    public boolean updateCart(
            int cartId,
            String customerId,
            int quantity) {

        if (quantity < 0) {
            return false;
        }

        Connection con = null;

        try {
            con = DBConnection.getConnection();
            con.setAutoCommit(false);

            // Verify that this cart item belongs to the customer
            String checkSql =
                "SELECT C.PCODE, P.PPRICE, P.PQTY "
              + "FROM CART C JOIN PRODUCT P ON C.PCODE = P.PCODE "
              + "WHERE C.CART_ID = ? AND C.CUSTOMER_ID = ? "
              + "FOR UPDATE OF C.QUANTITY";

            PreparedStatement checkPs =
                con.prepareStatement(checkSql);

            checkPs.setInt(1, cartId);
            checkPs.setString(2, customerId);

            ResultSet rs = checkPs.executeQuery();

            if (!rs.next()) {
                rs.close();
                checkPs.close();
                con.rollback();
                return false;
            }

            double price = rs.getDouble("PPRICE");
            int availableStock = rs.getInt("PQTY");

            rs.close();
            checkPs.close();

            if (quantity == 0) {

                String deleteSql =
                    "DELETE FROM CART "
                  + "WHERE CART_ID = ? AND CUSTOMER_ID = ?";

                PreparedStatement deletePs =
                    con.prepareStatement(deleteSql);

                deletePs.setInt(1, cartId);
                deletePs.setString(2, customerId);

                int rows = deletePs.executeUpdate();
                deletePs.close();

                con.commit();
                return rows > 0;
            }

            if (quantity > availableStock) {
                con.rollback();
                return false;
            }

            double totalPrice = price * quantity;

            String updateSql =
                "UPDATE CART SET QUANTITY = ?, TOTAL_PRICE = ? "
              + "WHERE CART_ID = ? AND CUSTOMER_ID = ?";

            PreparedStatement updatePs =
                con.prepareStatement(updateSql);

            updatePs.setInt(1, quantity);
            updatePs.setDouble(2, totalPrice);
            updatePs.setInt(3, cartId);
            updatePs.setString(4, customerId);

            int rows = updatePs.executeUpdate();

            updatePs.close();
            con.commit();

            return rows > 0;

        } catch (Exception e) {

            try {
                if (con != null) {
                    con.rollback();
                }
            } catch (Exception ex) {
                ex.printStackTrace();
            }

            e.printStackTrace();
            return false;

        } finally {

            try {
                if (con != null) {
                    con.setAutoCommit(true);
                    con.close();
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}
