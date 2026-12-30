
package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.bean.CustomerBean;
import com.dao.ChangePasswordDAO;

@WebServlet("/changePassword")
public class ChangePasswordServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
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

        String currentPassword =
            request.getParameter("currentPassword");

        String newPassword =
            request.getParameter("newPassword");

        String confirmPassword =
            request.getParameter("confirmPassword");

        if (currentPassword == null || currentPassword.isEmpty() ||
            newPassword == null || newPassword.length() < 8 ||
            confirmPassword == null ||
            !newPassword.equals(confirmPassword)) {

            response.sendRedirect("ChangePassword.jsp?error=invalid");
            return;
        }

        ChangePasswordDAO dao = new ChangePasswordDAO();

        boolean result = dao.changePassword(
            customer.getCustomerId(),
            currentPassword,
            newPassword
        );

        if (result) {
            response.sendRedirect("ChangePassword.jsp?success=1");
        } else {
            response.sendRedirect("ChangePassword.jsp?error=1");
        }
    }

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect("ChangePassword.jsp");
    }
}
