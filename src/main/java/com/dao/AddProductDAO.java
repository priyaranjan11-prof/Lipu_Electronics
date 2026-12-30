
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

import com.bean.ProductBean;
import com.util.DBConnection;

public class AddProductDAO {

    public boolean addProduct(ProductBean pb) {

        boolean status = false;

        String query = "INSERT INTO PRODUCT "
                + "(PCODE, PNAME, PCOMPANY, PPRICE, PQTY) "
                + "VALUES (?, ?, ?, ?, ?)";

        try {

            Connection con = DBConnection.getConnection();

            if (con == null) {
                return false;
            }

            PreparedStatement ps = con.prepareStatement(query);

            ps.setString(1, pb.getPcode());
            ps.setString(2, pb.getPname());
            ps.setString(3, pb.getPcompany());
            ps.setString(4, pb.getPprice());
            ps.setString(5, pb.getPqty());

            int result = ps.executeUpdate();

            if (result > 0) {
                status = true;
            }

            ps.close();
            con.close();

        } catch (Exception e) {

            e.printStackTrace();

        }

        return status;
    }
}
