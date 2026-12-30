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
import com.dao.CustomerOrderHistoryDAO;

@WebServlet("/customerOrderHistory")
public class CustomerOrderHistoryServlet extends HttpServlet {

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

        CustomerBean customer =
                (CustomerBean) session.getAttribute("customer");

        CustomerOrderHistoryDAO dao =
                new CustomerOrderHistoryDAO();

        ArrayList<String[]> orderList =
                dao.getOrderHistory(customer.getCustomerId());

        request.setAttribute("orderList", orderList);

        request.getRequestDispatcher("CustomerOrderHistory.jsp")
               .forward(request, response);
    }

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}