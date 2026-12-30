
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import com.util.DBConnection;

public class OrderDetailsDAO {

    public ArrayList<String[]> getOrderDetails(
            int orderId, String customerId) {

        ArrayList<String[]> details = new ArrayList<>();

        String sql = "SELECT O.ORDER_ID, " +
                     "TO_CHAR(O.ORDER_DATE, 'DD-MON-YYYY'), " +
                     "O.ORDER_STATUS, O.TOTAL_AMOUNT, " +
                     "P.PNAME, P.PCOMPANY, " +
                     "I.QUANTITY, I.UNIT_PRICE, I.TOTAL_PRICE " +
                     "FROM ORDERS O " +
                     "JOIN ORDER_ITEMS I ON O.ORDER_ID = I.ORDER_ID " +
                     "JOIN PRODUCT P ON I.PCODE = P.PCODE " +
                     "WHERE O.ORDER_ID = ? " +
                     "AND O.CUSTOMER_ID = ? " +
                     "ORDER BY I.ORDER_ITEM_ID";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, orderId);
            ps.setString(2, customerId);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    String[] row = new String[9];

                    row[0] = rs.getString(1);
                    row[1] = rs.getString(2);
                    row[2] = rs.getString(3);
                    row[3] = rs.getString(4);
                    row[4] = rs.getString(5);
                    row[5] = rs.getString(6);
                    row[6] = rs.getString(7);
                    row[7] = rs.getString(8);
                    row[8] = rs.getString(9);

                    details.add(row);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return details;
    }
}
