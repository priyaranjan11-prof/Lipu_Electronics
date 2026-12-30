package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.util.DBConnection;

public class CheckoutDAO {

    public String placeOrder(String customerId) {

        Connection con = null;

        try {
            con = DBConnection.getConnection();
            con.setAutoCommit(false);

            // Calculate the total amount from the customer's cart
            String totalQuery =
                "SELECT NVL(SUM(TOTAL_PRICE), 0) AS GRAND_TOTAL " +
                "FROM CART WHERE CUSTOMER_ID = ?";

            double grandTotal = 0;

            try (PreparedStatement ps = con.prepareStatement(totalQuery)) {
                ps.setString(1, customerId);

                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        grandTotal = rs.getDouble("GRAND_TOTAL");
                    }
                }
            }

            if (grandTotal <= 0) {
                con.rollback();
                return "EMPTY";
            }

            // Create the order
            String orderQuery =
                "INSERT INTO ORDERS " +
                "(ORDER_ID, CUSTOMER_ID, ORDER_DATE, TOTAL_AMOUNT, ORDER_STATUS) " +
                "VALUES (ORDER_SEQ.NEXTVAL, ?, SYSDATE, ?, 'PENDING')";

            try (PreparedStatement ps = con.prepareStatement(orderQuery)) {
                ps.setString(1, customerId);
                ps.setDouble(2, grandTotal);
                ps.executeUpdate();
            }

            // Get the generated order ID
            long orderId = 0;

            String idQuery =
                "SELECT ORDER_SEQ.CURRVAL AS ORDER_ID FROM DUAL";

            try (PreparedStatement ps = con.prepareStatement(idQuery);
                 ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    orderId = rs.getLong("ORDER_ID");
                }
            }

            // Copy cart products into ORDER_ITEMS and reduce stock
            String cartQuery =
                "SELECT PCODE, QUANTITY, TOTAL_PRICE " +
                "FROM CART WHERE CUSTOMER_ID = ?";

            try (PreparedStatement cartPs = con.prepareStatement(cartQuery)) {

                cartPs.setString(1, customerId);

                try (ResultSet rs = cartPs.executeQuery()) {

                    while (rs.next()) {

                        String pcode = rs.getString("PCODE");
                        int quantity = rs.getInt("QUANTITY");
                        double totalPrice = rs.getDouble("TOTAL_PRICE");
                        double unitPrice = totalPrice / quantity;

                        // Check and reduce available product stock
                        String stockQuery =
                            "UPDATE PRODUCT SET PQTY = PQTY - ? " +
                            "WHERE PCODE = ? AND PQTY >= ?";

                        try (PreparedStatement stockPs =
                                con.prepareStatement(stockQuery)) {

                            stockPs.setInt(1, quantity);
                            stockPs.setString(2, pcode);
                            stockPs.setInt(3, quantity);

                            int updated = stockPs.executeUpdate();

                            if (updated == 0) {
                                con.rollback();
                                return "OUT_OF_STOCK";
                            }
                        }

                        // Insert order item
                        String itemQuery =
                            "INSERT INTO ORDER_ITEMS " +
                            "(ORDER_ITEM_ID, ORDER_ID, PCODE, QUANTITY, " +
                            "UNIT_PRICE, TOTAL_PRICE) " +
                            "VALUES (ORDER_ITEM_SEQ.NEXTVAL, ?, ?, ?, ?, ?)";

                        try (PreparedStatement itemPs =
                                con.prepareStatement(itemQuery)) {

                            itemPs.setLong(1, orderId);
                            itemPs.setString(2, pcode);
                            itemPs.setInt(3, quantity);
                            itemPs.setDouble(4, unitPrice);
                            itemPs.setDouble(5, totalPrice);

                            itemPs.executeUpdate();
                        }
                    }
                }
            }

            // Clear the customer's cart after successful order placement
            String deleteQuery =
                "DELETE FROM CART WHERE CUSTOMER_ID = ?";

            try (PreparedStatement ps = con.prepareStatement(deleteQuery)) {
                ps.setString(1, customerId);
                ps.executeUpdate();
            }

            con.commit();

            return "SUCCESS";

        } catch (Exception e) {

            try {
                if (con != null) {
                    con.rollback();
                }
            } catch (Exception rollbackError) {
                rollbackError.printStackTrace();
            }

            e.printStackTrace();
            return "FAILED";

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