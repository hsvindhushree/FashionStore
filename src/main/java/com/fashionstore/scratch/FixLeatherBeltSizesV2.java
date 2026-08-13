package com.fashionstore.scratch;

import com.fashionstore.util.DBConnection;
import java.sql.*;
import java.util.HashMap;
import java.util.Map;

public class FixLeatherBeltSizesV2 {
    public static void main(String[] args) {
        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            
            // 1. Fix Image URLs again with more robust Unsplash links
            updateImage(conn, "Leather Belt", "https://images.unsplash.com/photo-1624222247344-550fb8ec5522?auto=format&fit=crop&w=400&h=500");
            updateImage(conn, "Kids Shirt", "https://images.unsplash.com/photo-1519278470209-c442d3c71957?auto=format&fit=crop&w=400&h=500");
            updateImage(conn, "Women Dress", "https://images.unsplash.com/photo-1539008835279-43467f5303bd?auto=format&fit=crop&w=400&h=500");

            // 2. Map existing sizes to numeric for Leather Belt
            int productId = -1;
            try (PreparedStatement ps = conn.prepareStatement("SELECT product_id FROM products WHERE product_name = 'Leather Belt'")) {
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) productId = rs.getInt("product_id");
                }
            }

            if (productId != -1) {
                Map<String, String> sizeMap = new HashMap<>();
                sizeMap.put("S", "30");
                sizeMap.put("M", "32");
                sizeMap.put("L", "34");
                sizeMap.put("XL", "36");

                try (PreparedStatement ps = conn.prepareStatement("SELECT variant_id, size FROM product_variants WHERE product_id = ?")) {
                    ps.setInt(1, productId);
                    try (ResultSet rs = ps.executeQuery()) {
                        while (rs.next()) {
                            int variantId = rs.getInt("variant_id");
                            String oldSize = rs.getString("size");
                            String newSize = sizeMap.getOrDefault(oldSize, "34"); // Default to 34 if unknown
                            
                            try (PreparedStatement ups = conn.prepareStatement("UPDATE product_variants SET size = ? WHERE variant_id = ?")) {
                                ups.setString(1, newSize);
                                ups.setInt(2, variantId);
                                ups.executeUpdate();
                            }
                        }
                    }
                }
                System.out.println("Updated Leather Belt sizes to numeric.");
            }

            conn.commit();
            System.out.println("Done!");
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
