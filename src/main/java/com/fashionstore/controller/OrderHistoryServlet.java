package com.fashionstore.controller;

import com.fashionstore.dao.OrderDAO;
import com.fashionstore.dao.impl.OrderDAOImpl;
import com.fashionstore.model.Order;
import com.fashionstore.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet("/order-history")
public class OrderHistoryServlet extends HttpServlet {
    private OrderDAO orderDAO = new OrderDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login");
            return;
        }

        List<Order> orders = orderDAO.getOrdersByUserId(user.getUserId());
        request.setAttribute("orders", orders);

        // Pass flash messages from redirect params
        String error = request.getParameter("error");
        String success = request.getParameter("success");
        if (error != null) request.setAttribute("errorMsg", error);
        if (success != null) request.setAttribute("successMsg", success);

        // Pass reward toast if present in session (set by OrderServlet after checkout)
        // The JSP reads it directly from session via ${rewardEarned} — no action needed here.

        request.getRequestDispatcher("WEB-INF/views/order-history.jsp").forward(request, response);
    }
}
