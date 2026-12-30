package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.bean.CustomerBean;
import com.dao.CustomerProfileDAO;

@WebServlet("/customerProfile")
public class CustomerProfileServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("customer") == null) {
            response.sendRedirect("CustomerLogin.html");
            return;
        }

        CustomerBean cb =
            (CustomerBean) session.getAttribute("customer");

        CustomerProfileDAO dao = new CustomerProfileDAO();

        String[] customer =
            dao.getCustomerProfile(cb.getCustomerId());

        if (customer == null) {
            response.sendRedirect("CustomerHome.jsp");
            return;
        }

        request.setAttribute("customer", customer);

        request.getRequestDispatcher("CustomerProfile.jsp")
               .forward(request, response);
    }

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}