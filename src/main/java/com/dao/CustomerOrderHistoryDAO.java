
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import com.util.DBConnection;

public class CustomerOrderHistoryDAO {

    public ArrayList<String[]> getOrderHistory(String customerId) {

        ArrayList<String[]> orderList = new ArrayList<>();

        String query =
            "SELECT O.ORDER_ID, " +
            "TO_CHAR(O.ORDER_DATE, 'DD-MON-YYYY') AS ORDER_DATE, " +
            "O.TOTAL_AMOUNT, " +
            "O.ORDER_STATUS, " +
            "NVL(SUM(I.QUANTITY), 0) AS TOTAL_ITEMS " +
            "FROM ORDERS O " +
            "LEFT JOIN ORDER_ITEMS I ON O.ORDER_ID = I.ORDER_ID " +
            "WHERE O.CUSTOMER_ID = ? " +
            "GROUP BY O.ORDER_ID, O.ORDER_DATE, " +
            "O.TOTAL_AMOUNT, O.ORDER_STATUS " +
            "ORDER BY O.ORDER_ID DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setString(1, customerId);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    String[] order = new String[5];

                    order[0] = rs.getString("ORDER_ID");
                    order[1] = rs.getString("ORDER_DATE");
                    order[2] = rs.getString("TOTAL_AMOUNT");
                    order[3] = rs.getString("ORDER_STATUS");
                    order[4] = rs.getString("TOTAL_ITEMS");

                    orderList.add(order);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return orderList;
    }
}
