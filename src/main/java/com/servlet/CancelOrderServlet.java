
package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.bean.CustomerBean;
import com.dao.CancelOrderDAO;

@WebServlet("/cancelOrder")
public class CancelOrderServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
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

        try {

            int orderId = Integer.parseInt(
                request.getParameter("orderId"));

            if (orderId <= 0) {
                response.sendRedirect("customerOrderHistory?error=invalid");
                return;
            }

            CancelOrderDAO dao = new CancelOrderDAO();

            boolean result = dao.cancelOrder(
                orderId,
                customer.getCustomerId()
            );

            if (result) {
                response.sendRedirect("customerOrderHistory?cancelled=1");
            } else {
                response.sendRedirect("customerOrderHistory?error=1");
            }

        } catch (NumberFormatException e) {

            response.sendRedirect("customerOrderHistory?error=invalid");

        }
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect("customerOrderHistory");
    }
}
