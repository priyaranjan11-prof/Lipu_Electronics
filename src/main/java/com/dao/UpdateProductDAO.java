
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

import com.bean.ProductBean;
import com.util.DBConnection;

public class UpdateProductDAO {

    public boolean updateProduct(ProductBean pb) {

        String query = "UPDATE PRODUCT SET PNAME=?, PCOMPANY=?, "
                     + "PPRICE=?, PQTY=? WHERE PCODE=?";

        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                System.out.println("Database connection failed");
                return false;
            }

            try (PreparedStatement ps = con.prepareStatement(query)) {

                ps.setString(1, pb.getPname());
                ps.setString(2, pb.getPcompany());
                ps.setString(3, pb.getPprice());
                ps.setString(4, pb.getPqty());
                ps.setString(5, pb.getPcode());

                int rows = ps.executeUpdate();

                return rows > 0;
            }

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
