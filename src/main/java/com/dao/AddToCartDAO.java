package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.util.DBConnection;

public class AddToCartDAO {

    public String addToCart(String customerId, String pcode, int quantity) {

        if (quantity <= 0) {
            return "INVALID";
        }

        String selectQuery =
            "SELECT PPRICE, PQTY FROM PRODUCT WHERE PCODE = ?";

        String insertQuery =
            "INSERT INTO CART (CART_ID, CUSTOMER_ID, PCODE, QUANTITY, TOTAL_PRICE) " +
            "VALUES (CART_SEQ.NEXTVAL, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                return "ERROR";
            }

            con.setAutoCommit(false);

            try {
                double price;
                int availableQuantity;

                try (PreparedStatement ps =
                         con.prepareStatement(selectQuery)) {

                    ps.setString(1, pcode);

                    try (ResultSet rs = ps.executeQuery()) {

                        if (!rs.next()) {
                            con.rollback();
                            return "NOT_FOUND";
                        }

                        price = rs.getDouble("PPRICE");
                        availableQuantity = rs.getInt("PQTY");
                    }
                }

                if (quantity > availableQuantity) {
                    con.rollback();
                    return "OUT_OF_STOCK";
                }

                double totalPrice = price * quantity;

                try (PreparedStatement ps =
                         con.prepareStatement(insertQuery)) {

                    ps.setString(1, customerId);
                    ps.setString(2, pcode);
                    ps.setInt(3, quantity);
                    ps.setDouble(4, totalPrice);

                    ps.executeUpdate();
                }

                con.commit();
                return "SUCCESS";

            } catch (Exception e) {
                con.rollback();
                e.printStackTrace();
                return "ERROR";
            }

        } catch (Exception e) {
            e.printStackTrace();
            return "ERROR";
        }
    }
}