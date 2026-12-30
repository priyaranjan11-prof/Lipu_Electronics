
package com.servlet;

import java.io.IOException;
import java.net.URLEncoder;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.DeleteProductDAO;

@WebServlet("/deleteProduct")
public class DeleteProductServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest req,
            HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("admin") == null) {
            res.sendRedirect("AdminLogin.html");
            return;
        }

        String pcode = req.getParameter("pcode");

        if (pcode == null || pcode.trim().isEmpty()) {
            res.sendRedirect("viewProducts");
            return;
        }

        DeleteProductDAO dao = new DeleteProductDAO();

        boolean status = dao.deleteProduct(pcode.trim());

        if (status) {
            res.sendRedirect("viewProducts?success=deleted");
        } else {
            res.sendRedirect("viewProducts?error=delete");
        }
    }
}
