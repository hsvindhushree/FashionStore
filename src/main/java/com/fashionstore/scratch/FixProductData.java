package com.fashionstore.scratch;

import com.fashionstore.util.DBConnection;
import java.sql.*;

public class FixProductData {
    public static void main(String[] args) {
        try (Connection conn = DBConnection.getConnection()) {
            // 1. Check/Add variants for Leather Belt
            ResultSet rs1 = conn.createStatement().executeQuery("SELECT product_id FROM products WHERE product_name = 'Leather Belt'");
            if (rs1.next()) {
                int pid = rs1.getInt("product_id");
                // Check if variants exist
                ResultSet rsV = conn.createStatement().executeQuery("SELECT count(*) FROM product_variants WHERE product_id = " + pid);
                rsV.next();
                if (rsV.getInt(1) == 0) {
                    System.out.println("Adding variants for Leather Belt...");
                    String[] sizes = {"S", "M", "L", "XL"};
                    for (String s : sizes) {
                        PreparedStatement ps = conn.prepareStatement("INSERT INTO product_variants (product_id, size, stock_quantity) VALUES (?, ?, ?)");
                        ps.setInt(1, pid);
                        ps.setString(2, s);
                        ps.setInt(3, 50);
                        ps.executeUpdate();
                    }
                }
            }

            // 2. Check/Add variants for Running Shoes
            ResultSet rs2 = conn.createStatement().executeQuery("SELECT product_id FROM products WHERE product_name = 'Running Shoes'");
            if (rs2.next()) {
                int pid = rs2.getInt("product_id");
                ResultSet rsV = conn.createStatement().executeQuery("SELECT count(*) FROM product_variants WHERE product_id = " + pid);
                rsV.next();
                if (rsV.getInt(1) == 0) {
                    System.out.println("Adding variants for Running Shoes...");
                    String[] sizes = {"7", "8", "9", "10", "11"};
                    for (String s : sizes) {
                        PreparedStatement ps = conn.prepareStatement("INSERT INTO product_variants (product_id, size, stock_quantity) VALUES (?, ?, ?)");
                        ps.setInt(1, pid);
                        ps.setString(2, s);
                        ps.setInt(3, 30);
                        ps.executeUpdate();
                    }
                }
            }
            
            System.out.println("Product data fix completed.");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
