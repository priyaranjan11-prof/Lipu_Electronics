
package com.servlet;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.bean.CustomerBean;
import com.dao.OrderDetailsDAO;

@WebServlet("/orderDetails")
public class OrderDetailsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("customer") == null) {
            response.sendRedirect("CustomerLogin.html");
            return;
        }

        String orderIdValue = request.getParameter("orderId");

        try {
            int orderId = Integer.parseInt(orderIdValue);

            if (orderId <= 0) {
                response.sendRedirect("customerOrderHistory");
                return;
            }

            CustomerBean customer =
                    (CustomerBean) session.getAttribute("customer");

            OrderDetailsDAO dao = new OrderDetailsDAO();

            ArrayList<String[]> details =
                    dao.getOrderDetails(orderId,
                            customer.getCustomerId());

            if (details.isEmpty()) {
                response.sendRedirect("customerOrderHistory");
                return;
            }

            request.setAttribute("orderDetails", details);

            request.getRequestDispatcher("OrderDetails.jsp")
                   .forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect("customerOrderHistory");
        }
    }

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
