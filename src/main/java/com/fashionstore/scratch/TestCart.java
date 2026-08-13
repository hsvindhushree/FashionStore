package com.fashionstore.scratch;

import com.fashionstore.dao.impl.CartDAOImpl;
import com.fashionstore.model.CartItem;
import java.util.List;

public class TestCart {
    public static void main(String[] args) {
        CartDAOImpl dao = new CartDAOImpl();
        List<CartItem> items = dao.getCartItemsByUserId(3);
        System.out.println("Cart items for user 3: " + items.size());
        for (CartItem item : items) {
            System.out.println("Product: " + item.getProduct().getProductName() + ", Qty: " + item.getQuantity());
        }
    }
}
