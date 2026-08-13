package com.fashionstore.scratch;

import com.fashionstore.util.DBConnection;
import java.io.FileWriter;
import java.sql.*;

public class FinalCheckNames {
    public static void main(String[] args) {
        try (Connection conn = DBConnection.getConnection();
             FileWriter fw = new FileWriter("C:\\FashionStore\\final_names.txt")) {
            fw.write("--- ALL PRODUCTS IN DB ---\n");
            ResultSet rs = conn.createStatement().executeQuery("SELECT product_id, product_name FROM products");
            while (rs.next()) {
                fw.write("ID: " + rs.getInt("product_id") + " | Name: [" + rs.getString("product_name") + "]\n");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
