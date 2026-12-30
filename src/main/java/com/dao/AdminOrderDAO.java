
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import com.util.DBConnection;

public class AdminOrderDAO {

    public ArrayList<String[]> getAllOrders() {

        ArrayList<String[]> orderList = new ArrayList<>();

        String query =
            "SELECT O.ORDER_ID, " +
            "O.CUSTOMER_ID, " +
            "TO_CHAR(O.ORDER_DATE, 'DD-MON-YYYY') AS ORDER_DATE, " +
            "O.TOTAL_AMOUNT, " +
            "O.ORDER_STATUS, " +
            "NVL(SUM(I.QUANTITY), 0) AS TOTAL_ITEMS, " +
            "NVL(LISTAGG(DISTINCT I.PCODE, ', ') " +
            "WITHIN GROUP (ORDER BY I.PCODE), 'N/A') AS PRODUCT_CODES " +
            "FROM ORDERS O " +
            "LEFT JOIN ORDER_ITEMS I ON O.ORDER_ID = I.ORDER_ID " +
            "GROUP BY O.ORDER_ID, O.CUSTOMER_ID, " +
            "O.ORDER_DATE, O.TOTAL_AMOUNT, O.ORDER_STATUS " +
            "ORDER BY O.ORDER_ID DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                String[] order = new String[7];

                order[0] = rs.getString("ORDER_ID");
                order[1] = rs.getString("CUSTOMER_ID");
                order[2] = rs.getString("ORDER_DATE");
                order[3] = rs.getString("TOTAL_AMOUNT");
                order[4] = rs.getString("ORDER_STATUS");
                order[5] = rs.getString("TOTAL_ITEMS");
                order[6] = rs.getString("PRODUCT_CODES");

                orderList.add(order);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return orderList;
    }
}
