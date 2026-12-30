package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.bean.CustomerBean;
import com.dao.CustomerLoginDAO;

@WebServlet("/customerLogin")
public class CustomerLoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String username = req.getParameter("username");
        String password = req.getParameter("password");

        CustomerLoginDAO dao = new CustomerLoginDAO();

        CustomerBean cb = dao.loginCustomer(username, password);

        if (cb != null) {

            HttpSession session = req.getSession();
            session.setAttribute("customer", cb);

            res.sendRedirect("CustomerHome.jsp");

        } else {

            res.sendRedirect("CustomerLogin.html?error=1");
        }
    }
}