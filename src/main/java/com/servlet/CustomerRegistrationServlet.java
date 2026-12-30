
package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.bean.CustomerBean;
import com.dao.CustomerRegisterDAO;

@WebServlet("/customerRegister")
public class CustomerRegistrationServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest req,
                          HttpServletResponse res)
                          throws ServletException, IOException {

        CustomerBean cb = new CustomerBean();

        cb.setUsername(req.getParameter("username"));
        cb.setPassword(req.getParameter("password"));
        cb.setName(req.getParameter("name"));
        cb.setDob(req.getParameter("dob"));
        cb.setMobile(req.getParameter("mobile"));
        cb.setEmail(req.getParameter("email"));
        cb.setAddress(req.getParameter("address"));
        cb.setAadhaar(req.getParameter("aadhaar"));
        cb.setPan(req.getParameter("pan"));

        CustomerRegisterDAO dao = new CustomerRegisterDAO();

        boolean status = dao.registerCustomer(cb);

        if (status) {
            res.sendRedirect("CustomerRegister.html?success=1");
        } else {
            res.sendRedirect("CustomerRegister.html?error=1");
        }
    }
}
