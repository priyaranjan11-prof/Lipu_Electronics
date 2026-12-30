
package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.bean.CustomerBean;
import com.dao.UpdateCartDAO;

@WebServlet("/updateCart")
public class UpdateCartServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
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

        try {

            int cartId = Integer.parseInt(
                request.getParameter("cartId"));

            int quantity = Integer.parseInt(
                request.getParameter("quantity"));

            if (cartId <= 0 || quantity < 0) {
                response.sendRedirect("viewCart?error=invalid");
                return;
            }

            UpdateCartDAO dao = new UpdateCartDAO();

            boolean result = dao.updateCart(
                cartId,
                customer.getCustomerId(),
                quantity
            );

            if (result) {
                response.sendRedirect("viewCart?success=1");
            } else {
                response.sendRedirect("viewCart?error=1");
            }

        } catch (NumberFormatException e) {

            response.sendRedirect("viewCart?error=invalid");

        }
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect("viewCart");
    }
}
