
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.util.DBConnection;

public class CancelOrderDAO {

    public boolean cancelOrder(int orderId, String customerId) {

        Connection con = null;

        try {
            con = DBConnection.getConnection();
            con.setAutoCommit(false);

            // Lock the order before cancellation
            String checkQuery =
                "SELECT ORDER_STATUS FROM ORDERS " +
                "WHERE ORDER_ID = ? AND CUSTOMER_ID = ? " +
                "FOR UPDATE";

            String status;

            try (PreparedStatement ps = con.prepareStatement(checkQuery)) {

                ps.setInt(1, orderId);
                ps.setString(2, customerId);

                try (ResultSet rs = ps.executeQuery()) {

                    if (!rs.next()) {
                        con.rollback();
                        return false;
                    }

                    status = rs.getString("ORDER_STATUS");
                }
            }

            // Allow cancellation only for eligible orders
            if (!"PENDING".equals(status) &&
                !"CONFIRMED".equals(status)) {

                con.rollback();
                return false;
            }

            // Restore product stock
            String stockQuery =
                "UPDATE PRODUCT P " +
                "SET P.PQTY = P.PQTY + " +
                "(SELECT SUM(I.QUANTITY) " +
                "FROM ORDER_ITEMS I " +
                "WHERE I.ORDER_ID = ? " +
                "AND I.PCODE = P.PCODE) " +
                "WHERE EXISTS " +
                "(SELECT 1 FROM ORDER_ITEMS I " +
                "WHERE I.ORDER_ID = ? " +
                "AND I.PCODE = P.PCODE)";

            try (PreparedStatement ps = con.prepareStatement(stockQuery)) {

                ps.setInt(1, orderId);
                ps.setInt(2, orderId);

                ps.executeUpdate();
            }

            // Update order status
            String updateQuery =
                "UPDATE ORDERS SET ORDER_STATUS = 'CANCELLED' " +
                "WHERE ORDER_ID = ? AND CUSTOMER_ID = ?";

            try (PreparedStatement ps = con.prepareStatement(updateQuery)) {

                ps.setInt(1, orderId);
                ps.setString(2, customerId);

                int rows = ps.executeUpdate();

                if (rows == 1) {
                    con.commit();
                    return true;
                } else {
                    con.rollback();
                    return false;
                }
            }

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
