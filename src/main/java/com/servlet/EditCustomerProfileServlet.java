
package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.bean.CustomerBean;
import com.dao.EditCustomerProfileDAO;

@WebServlet("/editCustomerProfile")
public class EditCustomerProfileServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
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

        String customerId = cb.getCustomerId();

        String name = request.getParameter("name");
        String mobile = request.getParameter("mobile");
        String email = request.getParameter("email");
        String address = request.getParameter("address");

        // Server-side validation
        if (name == null || name.trim().isEmpty() ||
            mobile == null || !mobile.matches("[0-9]{10}") ||
            email == null || !email.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$") ||
            address == null || address.trim().isEmpty()) {

            response.sendRedirect("customerProfile?error=invalid");
            return;
        }

        EditCustomerProfileDAO dao =
            new EditCustomerProfileDAO();

        boolean result = dao.updateCustomerProfile(
            customerId,
            name.trim(),
            mobile,
            email.trim(),
            address.trim()
        );

        if (result) {
            // Update the customer information in the current session
            cb.setName(name.trim());
            cb.setMobile(mobile);
            cb.setEmail(email.trim());
            cb.setAddress(address.trim());

            response.sendRedirect("customerProfile?success=1");
        } else {
            response.sendRedirect("customerProfile?error=1");
        }
    }

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect("customerProfile");
    }
}
