package com.fashionstore.scratch;

import com.fashionstore.util.DBConnection;
import java.sql.*;

public class FinalMatchImagesV4 {
    public static void main(String[] args) {
        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            
            // Updating images to be unmistakably matching the product names
            updateImage(conn, "Leather Belt", "https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=400&h=500&fit=crop");
            updateImage(conn, "Kids Shirt", "https://images.unsplash.com/photo-1622290291468-a28f7a7dc6a8?w=400&h=500&fit=crop");
            updateImage(conn, "Women Dress", "https://images.unsplash.com/photo-1496747611176-843222e1e57c?w=400&h=500&fit=crop");
            
            // Re-verifying others just in case
            updateImage(conn, "Running Shoes", "https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=400&h=500&fit=crop");
            updateImage(conn, "Men T-Shirt", "https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400&h=500&fit=crop");
            updateImage(conn, "Men Jeans", "https://images.unsplash.com/photo-1542272604-787c3835535d?w=400&h=500&fit=crop");
            updateImage(conn, "Women Kurti", "https://images.unsplash.com/photo-1583391733956-3750e0ff4e8b?w=400&h=500&fit=crop");

            conn.commit();
            System.out.println("Images updated to highly relevant matches.");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private static void updateImage(Connection conn, String name, String url) throws SQLException {
        try (PreparedStatement ps = conn.prepareStatement("UPDATE products SET image_url = ? WHERE product_name = ?")) {
            ps.setString(1, url);
            ps.setString(2, name);
            ps.executeUpdate();
        }
    }
}
