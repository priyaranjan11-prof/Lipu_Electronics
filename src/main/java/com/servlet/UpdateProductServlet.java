
package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.bean.ProductBean;
import com.dao.UpdateProductDAO;

@WebServlet("/updateProduct")
public class UpdateProductServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest req,
            HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("admin") == null) {
            res.sendRedirect("AdminLogin.html");
            return;
        }

        ProductBean pb = new ProductBean();

        pb.setPcode(req.getParameter("pcode"));
        pb.setPname(req.getParameter("pname"));
        pb.setPcompany(req.getParameter("pcompany"));
        pb.setPprice(req.getParameter("pprice"));
        pb.setPqty(req.getParameter("pqty"));

        UpdateProductDAO dao = new UpdateProductDAO();

        boolean status = dao.updateProduct(pb);

        if (status) {
            res.sendRedirect("viewProducts?success=updated");
        } else {
            res.sendRedirect("editProduct?pcode="
                    + java.net.URLEncoder.encode(
                            pb.getPcode(), "UTF-8")
                    + "&error=1");
        }
    }
}
