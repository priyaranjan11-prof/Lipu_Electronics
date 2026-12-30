
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.bean.ProductBean;
import com.util.DBConnection;

public class ProductDAO {

    public List<ProductBean> viewProducts() {

        List<ProductBean> products = new ArrayList<>();

        String sql = "SELECT * FROM PRODUCT ORDER BY PCODE";

        try {
            Connection con = DBConnection.getConnection();

            if (con == null) {
                return products;
            }

            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                ProductBean pb = new ProductBean();

                pb.setPcode(rs.getString("PCODE"));
                pb.setPname(rs.getString("PNAME"));
                pb.setPcompany(rs.getString("PCOMPANY"));
                pb.setPprice(rs.getString("PPRICE"));
                pb.setPqty(rs.getString("PQTY"));

                products.add(pb);
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return products;
    }
}
