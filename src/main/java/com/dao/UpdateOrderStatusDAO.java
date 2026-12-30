
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.util.DBConnection;

public class UpdateOrderStatusDAO {

    public boolean updateOrderStatus(int orderId, String status) {

        if (status == null ||
            !(status.equals("PENDING") ||
              status.equals("CONFIRMED") ||
              status.equals("SHIPPED") ||
              status.equals("DELIVERED") ||
              status.equals("CANCELLED"))) {

            return false;
        }

        Connection con = null;

        try {

            con = DBConnection.getConnection();
            con.setAutoCommit(false);

            // Step 1: Lock the order and read its current status

            String checkSql =
                "SELECT ORDER_STATUS FROM ORDERS " +
                "WHERE ORDER_ID = ? FOR UPDATE";

            String currentStatus;

            try (PreparedStatement ps = con.prepareStatement(checkSql)) {

                ps.setInt(1, orderId);

                try (ResultSet rs = ps.executeQuery()) {

                    if (!rs.next()) {
                        con.rollback();
                        return false;
                    }

                    currentStatus = rs.getString("ORDER_STATUS");
                }
            }

            // Step 2: Prevent repeated cancellation
            // Also prevent changing an already cancelled order.

            if ("CANCELLED".equals(currentStatus)) {

                con.rollback();
                return false;
            }

            // Step 3: Restore product stock when admin cancels

            if ("CANCELLED".equals(status)) {

                String stockSql =
                    "UPDATE PRODUCT P " +
                    "SET PQTY = PQTY + " +
                    "(SELECT NVL(SUM(I.QUANTITY), 0) " +
                    " FROM ORDER_ITEMS I " +
                    " WHERE I.ORDER_ID = ? " +
                    " AND I.PCODE = P.PCODE) " +
                    "WHERE EXISTS " +
                    "(SELECT 1 FROM ORDER_ITEMS I " +
                    " WHERE I.ORDER_ID = ? " +
                    " AND I.PCODE = P.PCODE)";

                try (PreparedStatement ps =
                         con.prepareStatement(stockSql)) {

                    ps.setInt(1, orderId);
                    ps.setInt(2, orderId);

                    ps.executeUpdate();
                }
            }

            // Step 4: Update order status

            String updateSql =
                "UPDATE ORDERS SET ORDER_STATUS = ? " +
                "WHERE ORDER_ID = ?";

            int rowsUpdated;

            try (PreparedStatement ps =
                     con.prepareStatement(updateSql)) {

                ps.setString(1, status);
                ps.setInt(2, orderId);

                rowsUpdated = ps.executeUpdate();
            }

            // Step 5: Commit transaction

            if (rowsUpdated == 1) {

                con.commit();
                return true;

            } else {

                con.rollback();
                return false;
            }

        } catch (Exception e) {

            e.printStackTrace();

            try {
                if (con != null) {
                    con.rollback();
                }
            } catch (Exception ex) {
                ex.printStackTrace();
            }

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
