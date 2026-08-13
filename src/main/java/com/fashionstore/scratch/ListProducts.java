package com.fashionstore.scratch;

import com.fashionstore.util.DBConnection;
import java.sql.*;

public class ListProducts {
    public static void main(String[] args) {
        try (Connection conn = DBConnection.getConnection()) {
            ResultSet rs = conn.createStatement().executeQuery("SELECT p.product_name, c.category_name FROM products p JOIN categories c ON p.category_id = c.category_id");
            while (rs.next()) {
                System.out.println(rs.getString("product_name") + " | " + rs.getString("category_name"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
