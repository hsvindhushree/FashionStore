package com.fashionstore.scratch;

import com.fashionstore.util.DBConnection;
import java.sql.*;

public class CheckImageURLs {
    public static void main(String[] args) {
        try (Connection conn = DBConnection.getConnection()) {
            ResultSet rs = conn.createStatement().executeQuery("SELECT product_name, image_url FROM products");
            while (rs.next()) {
                System.out.println("'" + rs.getString("product_name") + "' -> " + rs.getString("image_url"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
