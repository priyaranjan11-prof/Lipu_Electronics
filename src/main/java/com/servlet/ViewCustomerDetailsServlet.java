
package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.CustomerDAO;

@WebServlet("/viewCustomerDetails")
public class ViewCustomerDetailsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("admin") == null) {
            response.sendRedirect("AdminLogin.html");
            return;
        }

        String customerId = request.getParameter("customerId");

        if (customerId == null || customerId.trim().isEmpty()) {
            response.sendRedirect("adminCustomers");
            return;
        }

        CustomerDAO dao = new CustomerDAO();
        String[] customer = dao.getCustomerById(customerId);

        if (customer == null) {
            response.sendRedirect("adminCustomers?error=notfound");
            return;
        }

        request.setAttribute("customer", customer);

        request.getRequestDispatcher("ViewCustomerDetails.jsp")
               .forward(request, response);
    }

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);
    }
}
