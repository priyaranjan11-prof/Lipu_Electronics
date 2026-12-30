
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import com.util.DBConnection;

public class CustomerDAO {

    // Retrieve all customers
    public ArrayList<String[]> getAllCustomers() {

        ArrayList<String[]> customerList = new ArrayList<>();

        String sql = "SELECT CUSTOMER_ID, NAME, MOBILE, EMAIL, "
                   + "USERNAME, ADDRESS FROM CUSTOMER "
                   + "ORDER BY CUSTOMER_ID";

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                String[] customer = new String[6];

                customer[0] = rs.getString("CUSTOMER_ID");
                customer[1] = rs.getString("NAME");
                customer[2] = rs.getString("MOBILE");
                customer[3] = rs.getString("EMAIL");
                customer[4] = rs.getString("USERNAME");
                customer[5] = rs.getString("ADDRESS");

                customerList.add(customer);
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return customerList;
    }

    // Retrieve one customer using Customer ID
    public String[] getCustomerById(String customerId) {

        String[] customer = null;

        String sql = "SELECT CUSTOMER_ID, NAME, DOB, MOBILE, EMAIL, "
                   + "ADDRESS, AADHAAR, PAN, USERNAME "
                   + "FROM CUSTOMER WHERE CUSTOMER_ID = ?";

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, customerId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                customer = new String[9];

                customer[0] = rs.getString("CUSTOMER_ID");
                customer[1] = rs.getString("NAME");
                customer[2] = rs.getString("DOB");
                customer[3] = rs.getString("MOBILE");
                customer[4] = rs.getString("EMAIL");
                customer[5] = rs.getString("ADDRESS");
                customer[6] = rs.getString("AADHAAR");
                customer[7] = rs.getString("PAN");
                customer[8] = rs.getString("USERNAME");
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return customer;
    }
}
