package com.fashionstore.util;

import com.fashionstore.dao.OrderDAO;
import com.fashionstore.dao.impl.OrderDAOImpl;
import com.fashionstore.model.Order;

import java.util.List;
import java.time.DayOfWeek;
import java.sql.Timestamp;

public class TestDB {
    public static void main(String[] args) {
        OrderDAO orderDAO = new OrderDAOImpl();
        List<Order> allOrders = orderDAO.getAllOrders();
        System.out.println("Total Orders: " + allOrders.size());
        
        double[] salesByDay = new double[7];
        for (Order order : allOrders) {
            Timestamp orderDate = order.getOrderDate();
            System.out.println("Order ID: " + order.getOrderId() + " | Date: " + orderDate + " | Amount: " + order.getTotalAmount() + " | Status: " + order.getOrderStatus());
            if (orderDate != null) {
                DayOfWeek dayOfWeek = orderDate.toLocalDateTime().getDayOfWeek();
                int index = dayOfWeek.getValue() - 1;
                salesByDay[index] += order.getTotalAmount();
            }
        }
        
        System.out.print("Sales by Day (Mon-Sun): [");
        for (int i = 0; i < 7; i++) {
            System.out.print(salesByDay[i] + (i < 6 ? ", " : ""));
        }
        System.out.println("]");
    }
}
