package com.fashionstore.scratch;

import com.fashionstore.util.DBConnection;
import java.sql.*;

public class DeepCheckImages {
    public static void main(String[] args) {
        try (Connection conn = DBConnection.getConnection()) {
            ResultSet rs = conn.createStatement().executeQuery("SELECT product_name, image_url FROM products");
            while (rs.next()) {
                String name = rs.getString("product_name");
                String url = rs.getString("image_url");
                System.out.println("Product: [" + name + "]");
                System.out.println("URL: [" + (url != null ? url : "NULL") + "]");
                if (url != null) {
                    System.out.println("Starts with http? " + url.startsWith("http"));
                    System.out.println("Trimmed starts with http? " + url.trim().startsWith("http"));
                }
                System.out.println("---");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
