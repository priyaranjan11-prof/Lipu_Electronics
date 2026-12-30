package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.bean.CustomerBean;
import com.dao.AddToCartDAO;

@WebServlet("/addToCart")
public class AddToCartServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null ||
            session.getAttribute("customer") == null) {

            res.sendRedirect("CustomerLogin.html");
            return;
        }

        try {
            CustomerBean customer =
                (CustomerBean) session.getAttribute("customer");

            String pcode = req.getParameter("pcode");
            int quantity = Integer.parseInt(req.getParameter("quantity"));

            AddToCartDAO dao = new AddToCartDAO();

            String result = dao.addToCart(
                customer.getCustomerId(), pcode, quantity
            );

            if ("SUCCESS".equals(result)) {
                res.sendRedirect("viewCart?success=1");
            } else if ("OUT_OF_STOCK".equals(result)) {
                res.sendRedirect("viewCustomerProducts?error=stock");
            } else if ("INVALID".equals(result)) {
                res.sendRedirect("viewCustomerProducts?error=invalid");
            } else if ("NOT_FOUND".equals(result)) {
                res.sendRedirect("viewCustomerProducts?error=notfound");
            } else {
                res.sendRedirect("viewCustomerProducts?error=failed");
            }

        } catch (NumberFormatException e) {
            res.sendRedirect("viewCustomerProducts?error=invalid");
        }
    }
}