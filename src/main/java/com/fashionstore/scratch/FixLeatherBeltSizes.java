package com.fashionstore.scratch;

import com.fashionstore.util.DBConnection;
import java.sql.*;

public class FixLeatherBeltSizes {
    public static void main(String[] args) {
        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            
            // Fix Variants for Leather Belt - change to numeric
            String productName = "Leather Belt";
            String[] numericSizes = {"32", "34", "36", "38", "40"};
            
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

                // Insert new numeric variants
                String sql = "INSERT INTO product_variants (product_id, size, stock_quantity) VALUES (?, ?, ?)";
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    for (String size : numericSizes) {
                        ps.setInt(1, productId);
                        ps.setString(2, size);
                        ps.setInt(3, 100);
                        ps.addBatch();
                    }
                    ps.executeBatch();
                }
                System.out.println("Fixed sizes for Leather Belt to numeric.");
            }

            conn.commit();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
