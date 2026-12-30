
package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.DeleteCustomerDAO;

@WebServlet("/deleteCustomer")
public class DeleteCustomerServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("admin") == null) {
            response.sendRedirect("AdminLogin.html");
            return;
        }

        String customerId = request.getParameter("customerId");

        if (customerId == null || customerId.trim().isEmpty()) {
            response.sendRedirect("adminCustomers?error=invalid");
            return;
        }

        DeleteCustomerDAO dao = new DeleteCustomerDAO();

        boolean deleted = dao.deleteCustomer(customerId);

        if (deleted) {
            response.sendRedirect("adminCustomers?success=deleted");
        } else {
            response.sendRedirect("adminCustomers?error=deletefailed");
        }
    }
}
