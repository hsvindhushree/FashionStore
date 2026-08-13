package com.fashionstore.controller;

import com.fashionstore.dao.OrderDAO;
import com.fashionstore.dao.ProductDAO;
import com.fashionstore.dao.UserDAO;
import com.fashionstore.dao.impl.OrderDAOImpl;
import com.fashionstore.dao.impl.ProductDAOImpl;
import com.fashionstore.dao.impl.UserDAOImpl;
import com.fashionstore.model.Order;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;
import java.time.LocalDate;
import java.sql.Timestamp;
import java.util.Map;
import java.util.LinkedHashMap;

@WebServlet("/admin-dashboard")
public class AdminDashboardServlet extends HttpServlet {
    private ProductDAO productDAO = new ProductDAOImpl();
    private OrderDAO orderDAO = new OrderDAOImpl();
    private UserDAO userDAO = new UserDAOImpl();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Order> allOrders = orderDAO.getAllOrders();
        double totalRevenue = allOrders.stream().filter(o -> "Delivered".equals(o.getOrderStatus())).mapToDouble(Order::getTotalAmount).sum();
        
        // Date parsing for filter
        String startDateStr = request.getParameter("startDate");
        String endDateStr = request.getParameter("endDate");
        
        LocalDate endDate = (endDateStr != null && !endDateStr.isEmpty()) ? LocalDate.parse(endDateStr) : LocalDate.now();
        LocalDate startDate = (startDateStr != null && !startDateStr.isEmpty()) ? LocalDate.parse(startDateStr) : endDate.minusDays(6);
        
        if (startDate.isAfter(endDate)) {
            LocalDate temp = startDate;
            startDate = endDate;
            endDate = temp;
        }

        // Initialize map with all dates in range
        Map<LocalDate, Double> salesByDate = new LinkedHashMap<>();
        LocalDate current = startDate;
        while (!current.isAfter(endDate)) {
            salesByDate.put(current, 0.0);
            current = current.plusDays(1);
        }

        // Aggregate sales
        for (Order order : allOrders) {
            Timestamp orderDate = order.getOrderDate();
            if (orderDate != null) {
                LocalDate localOrderDate = orderDate.toLocalDateTime().toLocalDate();
                if (!localOrderDate.isBefore(startDate) && !localOrderDate.isAfter(endDate)) {
                    salesByDate.put(localOrderDate, salesByDate.get(localOrderDate) + order.getTotalAmount());
                }
            }
        }
        
        StringBuilder chartLabels = new StringBuilder("[");
        StringBuilder salesData = new StringBuilder("[");
        int count = 0;
        int size = salesByDate.size();
        for (Map.Entry<LocalDate, Double> entry : salesByDate.entrySet()) {
            chartLabels.append("'").append(entry.getKey().toString()).append("'");
            salesData.append(entry.getValue());
            if (count < size - 1) {
                chartLabels.append(", ");
                salesData.append(", ");
            }
            count++;
        }
        chartLabels.append("]");
        salesData.append("]");

        request.setAttribute("totalProducts", productDAO.getAllProducts().size());
        request.setAttribute("totalOrders", allOrders.size());
        request.setAttribute("totalUsers", userDAO.getAllUsers().size());
        request.setAttribute("totalRevenue", totalRevenue);
        request.setAttribute("recentOrders", allOrders.subList(0, Math.min(allOrders.size(), 5)));
        request.setAttribute("salesData", salesData.toString());
        request.setAttribute("chartLabels", chartLabels.toString());
        request.setAttribute("startDate", startDate.toString());
        request.setAttribute("endDate", endDate.toString());

        request.getRequestDispatcher("WEB-INF/views/admin/dashboard.jsp").forward(request, response);
    }
}
