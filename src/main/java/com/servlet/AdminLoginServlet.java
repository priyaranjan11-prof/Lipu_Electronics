
package com.servlet;

import java.io.IOException;

import com.bean.AdminBean;
import com.dao.AdminDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/adminLogin")
public class AdminLoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String username = req.getParameter("username");
        String password = req.getParameter("password");

        AdminBean ab = new AdminBean();

        ab.setUsername(username);
        ab.setPassword(password);

        AdminDAO ad = new AdminDAO();

        boolean status = ad.adminLogin(ab);

        if (status) {

            HttpSession session = req.getSession();

            session.setAttribute("admin", username);

            res.sendRedirect("AdminHome.jsp");

        } else {

            res.sendRedirect("AdminLogin.html?error=invalid");

        }
    }
}
