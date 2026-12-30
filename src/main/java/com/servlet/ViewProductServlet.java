
package com.servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.bean.ProductBean;
import com.dao.ProductDAO;

@WebServlet("/viewProducts")
public class ViewProductServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("admin") == null) {
            response.sendRedirect("AdminLogin.html");
            return;
        }
        

        ProductDAO dao = new ProductDAO();
      // ((HttpServletResponse) request).sendRedirect("https://www.google.com/");

        List<ProductBean> products = dao.viewProducts();

        request.setAttribute("products", products);

        request.getRequestDispatcher("ViewProduct.jsp")
               .forward(request, response);
        
    }
}
