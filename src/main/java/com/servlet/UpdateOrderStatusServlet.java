
package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.UpdateOrderStatusDAO;

@WebServlet("/updateOrderStatus")
public class UpdateOrderStatusServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("admin") == null) {

            response.sendRedirect("AdminLogin.html");
            return;
        }

        try {

            String orderIdValue = request.getParameter("orderId");
            String status = request.getParameter("status");

            if (orderIdValue == null || status == null) {
                response.sendRedirect("adminOrders?error=1");
                return;
            }

            int orderId = Integer.parseInt(orderIdValue);

            if (orderId <= 0) {
                response.sendRedirect("adminOrders?error=1");
                return;
            }

            UpdateOrderStatusDAO dao = new UpdateOrderStatusDAO();

            boolean result = dao.updateOrderStatus(orderId, status);

            if (result) {
                response.sendRedirect("adminOrders?success=1");
            } else {
                response.sendRedirect("adminOrders?error=1");
            }

        } catch (Exception e) {

            e.printStackTrace();
            response.sendRedirect("adminOrders?error=1");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect("adminOrders");
    }
}
