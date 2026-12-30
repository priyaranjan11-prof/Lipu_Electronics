
package com.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.bean.ProductBean;
import com.util.DBConnection;

@WebServlet("/editProduct")
public class EditProductServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest req,
            HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("admin") == null) {
            res.sendRedirect("AdminLogin.html");
            return;
        }

        String pcode = req.getParameter("pcode");

        if (pcode == null || pcode.trim().isEmpty()) {
            res.sendRedirect("viewProducts");
            return;
        }

        String query = "SELECT * FROM PRODUCT WHERE PCODE=?";

        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                throw new Exception("Database connection failed");
            }

            try (PreparedStatement ps = con.prepareStatement(query)) {

                ps.setString(1, pcode.trim());

                try (ResultSet rs = ps.executeQuery()) {

                    if (rs.next()) {

                        ProductBean pb = new ProductBean();

                        pb.setPcode(rs.getString("PCODE"));
                        pb.setPname(rs.getString("PNAME"));
                        pb.setPcompany(rs.getString("PCOMPANY"));
                        pb.setPprice(rs.getString("PPRICE"));
                        pb.setPqty(rs.getString("PQTY"));

                        req.setAttribute("product", pb);

                        req.getRequestDispatcher("EditProduct.jsp")
                           .forward(req, res);

                    } else {
                        res.sendRedirect("viewProducts?error=notfound");
                    }
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            res.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Unable to retrieve product details");
        }
    }
}
