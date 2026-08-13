package com.fashionstore.scratch;

import com.fashionstore.util.DBConnection;
import java.sql.*;

public class FinalFixAll {
    public static void main(String[] args) {
        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            
            // 1. Update Product Images
            updateProductImage(conn, "Running Shoes", "https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=400&h=500&fit=crop");
            updateProductImage(conn, "Leather Belt", "https://images.unsplash.com/photo-1624222247344-550fb8ec5522?w=400&h=500&fit=crop");
            updateProductImage(conn, "Kids Shirt", "https://images.unsplash.com/photo-1519278470209-c442d3c71957?w=400&h=500&fit=crop");
            updateProductImage(conn, "Men T-Shirt", "https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400&h=500&fit=crop");
            updateProductImage(conn, "Men Jeans", "https://images.unsplash.com/photo-1542272604-787c3835535d?w=400&h=500&fit=crop");
            updateProductImage(conn, "Women Dress", "https://images.unsplash.com/photo-1539008835279-43467f5303bd?w=400&h=500&fit=crop");
            updateProductImage(conn, "Women Kurti", "https://images.unsplash.com/photo-1583391733956-3750e0ff4e8b?w=400&h=500&fit=crop");

            // 2. Fix Variants for Running Shoes
            fixVariants(conn, "Running Shoes", new String[]{"6", "7", "8", "9", "10", "11"});

            // 3. Fix Variants for Leather Belt
            fixVariants(conn, "Leather Belt", new String[]{"S", "M", "L", "XL"});

            conn.commit();
            System.out.println("Database updated successfully!");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private static void updateProductImage(Connection conn, String name, String url) throws SQLException {
        String sql = "UPDATE products SET image_url = ? WHERE product_name = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, url);
            ps.setString(2, name);
            ps.executeUpdate();
        }
    }

    private static void fixVariants(Connection conn, String productName, String[] sizes) throws SQLException {
        // Find product ID
        int productId = -1;
        try (PreparedStatement ps = conn.prepareStatement("SELECT product_id FROM products WHERE product_name = ?")) {
            ps.setString(1, productName);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    productId = rs.getInt("product_id");
                }
            }
        }

        if (productId != -1) {
            // Delete existing variants
            try (PreparedStatement ps = conn.prepareStatement("DELETE FROM product_variants WHERE product_id = ?")) {
                ps.setInt(1, productId);
                ps.executeUpdate();
            }

            // Insert new variants
            String sql = "INSERT INTO product_variants (product_id, size, stock_quantity) VALUES (?, ?, ?)";
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                for (String size : sizes) {
                    ps.setInt(1, productId);
                    ps.setString(2, size);
                    ps.setInt(3, 100); // Default stock
                    ps.addBatch();
                }
                ps.executeBatch();
            }
            System.out.println("Fixed variants for: " + productName);
        } else {
            System.out.println("Product not found: " + productName);
        }
    }
}
