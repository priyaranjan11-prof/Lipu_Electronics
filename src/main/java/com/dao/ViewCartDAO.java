package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import com.util.DBConnection;

public class ViewCartDAO {

    public ArrayList<String[]> viewCart(String customerId) {

        ArrayList<String[]> cartList = new ArrayList<>();

        String query =
            "SELECT C.CART_ID, C.PCODE, P.PNAME, P.PCOMPANY, " +
            "P.PPRICE, C.QUANTITY, C.TOTAL_PRICE " +
            "FROM CART C " +
            "JOIN PRODUCT P ON C.PCODE = P.PCODE " +
            "WHERE C.CUSTOMER_ID = ? " +
            "ORDER BY C.CART_ID";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setString(1, customerId);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    String[] item = new String[7];

                    item[0] = rs.getString("CART_ID");
                    item[1] = rs.getString("PCODE");
                    item[2] = rs.getString("PNAME");
                    item[3] = rs.getString("PCOMPANY");
                    item[4] = rs.getString("PPRICE");
                    item[5] = rs.getString("QUANTITY");
                    item[6] = rs.getString("TOTAL_PRICE");

                    cartList.add(item);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return cartList;
    }
}