package com.fashionstore.scratch;

import com.fashionstore.util.DBConnection;
import java.io.FileWriter;
import java.sql.*;

public class CheckProductData {
    public static void main(String[] args) {
        try (Connection conn = DBConnection.getConnection();
             FileWriter fw = new FileWriter("db_output.txt")) {
            fw.write("--- PRODUCTS ---\n");
            ResultSet rs = conn.createStatement().executeQuery("SELECT product_id, product_name FROM products");
            while (rs.next()) {
                fw.write("ID: " + rs.getInt("product_id") + " | Name: '" + rs.getString("product_name") + "'\n");
                
                PreparedStatement ps = conn.prepareStatement("SELECT variant_id, size FROM product_variants WHERE product_id = ?");
                ps.setInt(1, rs.getInt("product_id"));
                ResultSet rs2 = ps.executeQuery();
                while (rs2.next()) {
                    fw.write("  - Variant: " + rs2.getInt("variant_id") + " | Size: " + rs2.getString("size") + "\n");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
