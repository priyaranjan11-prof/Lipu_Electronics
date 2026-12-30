package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.bean.CustomerBean;
import com.dao.CheckoutDAO;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("customer") == null) {

            response.sendRedirect("CustomerLogin.html");
            return;
        }

        CustomerBean customer =
            (CustomerBean) session.getAttribute("customer");

        CheckoutDAO dao = new CheckoutDAO();

        String result = dao.placeOrder(customer.getCustomerId());

        if ("SUCCESS".equals(result)) {

            response.sendRedirect("OrderSuccess.jsp");

        } else if ("EMPTY".equals(result)) {

            response.sendRedirect("viewCart?error=empty");

        } else if ("OUT_OF_STOCK".equals(result)) {

            response.sendRedirect("viewCart?error=stock");

        } else {

            response.sendRedirect("viewCart?error=failed");
        }
    }

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect("viewCart");
    }
}