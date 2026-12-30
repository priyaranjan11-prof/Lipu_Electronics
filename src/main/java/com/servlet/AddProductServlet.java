
package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.bean.ProductBean;
import com.dao.AddProductDAO;

@WebServlet("/addProduct")
public class AddProductServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("admin") == null) {
            res.sendRedirect("AdminLogin.html");
            return;
        }

        String pcode = req.getParameter("pcode");
        String pname = req.getParameter("pname");
        String pcompany = req.getParameter("pcompany");
        String pprice = req.getParameter("pprice");
        String pqty = req.getParameter("pqty");

        ProductBean pb = new ProductBean();

        pb.setPcode(pcode);
        pb.setPname(pname);
        pb.setPcompany(pcompany);
        pb.setPprice(pprice);
        pb.setPqty(pqty);

        AddProductDAO dao = new AddProductDAO();

        boolean status = dao.addProduct(pb);

        if (status) {
            res.sendRedirect("AddProduct.html?success=1");
        } else {
            res.sendRedirect("AddProduct.html?error=1");
        }
    }
}
