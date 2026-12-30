package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import com.bean.ProductBean;
import com.util.DBConnection;

public class ViewCustomerProductDAO {

    public ArrayList<ProductBean> viewProducts() {

        ArrayList<ProductBean> productList = new ArrayList<>();

        String query = "SELECT * FROM PRODUCT ORDER BY PCODE";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                ProductBean pb = new ProductBean();

                pb.setPcode(rs.getString("PCODE"));
                pb.setPname(rs.getString("PNAME"));
                pb.setPcompany(rs.getString("PCOMPANY"));
                pb.setPprice(rs.getString("PPRICE"));
                pb.setPqty(rs.getString("PQTY"));

                productList.add(pb);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return productList;
    }
}